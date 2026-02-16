# Behavioral Contracts

## What is a behavioral contract?
A behavioral contract describes what a device guarantees about its timing, sequencing, and fault behavior. It answers: "If I send this command, what will happen and when?"

## Why behavioral contracts matter
Without contracts, integrators must guess timing and behavior from datasheets (if available) or from physical testing. Contracts make simulation deterministic and testable.

## Contract format
Contracts are documented in device READMEs using plain language. Future spec versions may define a formal contract schema.

### Timing contracts
- "Extend command -> extended limit feedback within 80 ms +/- 5 ms"
- "Motor enable -> running feedback within 20 ms +/- 5 ms"

### Sequencing contracts
- "Retract must complete before extend is accepted"
- "Enable must be held for at least 2 scan cycles"

### Fault contracts
- "Simultaneous extend + retract -> fault output active"
- "Loss of pressure -> all outputs deactivated within 50 ms"

### Race condition handling
- "If extend and retract arrive in same scan cycle, retract wins"
- "If enable is toggled faster than response_time_ms, behavior is undefined"

## Example
For a pneumatic clamp:
```
Contract: extend_timing
  Precondition: retracted limit is active
  Trigger: command_extend = true
  Guarantee: limit_extended = true within 80 ms +/- 5 ms
  Failure: if not reached within 200 ms, raise fault
```

## Enforcement
In v0.1, contracts are informational. Future tooling may validate contracts in simulation.
