// Siemens Structured Text example for Festo DHPS-32
// Maps MDSim signals to S7 PLC I/O

PROGRAM ClampControl
VAR
    command_extend  AT %Q0.0 : BOOL;  // Output to device
    command_retract AT %Q0.1 : BOOL;  // Output to device
    limit_extended  AT %I0.0 : BOOL;  // Input from device
    limit_retracted AT %I0.1 : BOOL;  // Input from device
    
    state : INT := 0;
END_VAR

CASE state OF
    0: // Idle - retracted
        command_extend := FALSE;
        command_retract := FALSE;
        IF start_cycle THEN
            state := 1;
        END_IF;
    
    1: // Extending
        command_extend := TRUE;
        command_retract := FALSE;
        IF limit_extended THEN
            state := 2;
        END_IF;
    
    2: // Extended - hold
        command_extend := TRUE;
        command_retract := FALSE;
        IF release_cycle THEN
            state := 3;
        END_IF;
    
    3: // Retracting
        command_extend := FALSE;
        command_retract := TRUE;
        IF limit_retracted THEN
            state := 0;
        END_IF;
END_CASE;

END_PROGRAM
