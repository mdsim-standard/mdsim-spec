# PLC Integration Guide

## Signal mapping
MDSim defines signals with a `plc_address` field. This is a free-form string that maps to your PLC's addressing scheme.

Common conventions:
- Siemens S7: `Q0.0`, `I0.0`, `MW10`
- Allen-Bradley: `Local:1:O.Data.0`, `Local:1:I.Data.0`
- Beckhoff: `%QX0.0`, `%IX0.0`

MDSim does not enforce any addressing format. The `plc_address` field is informational and helps integrators map signals to their specific PLC configuration.

## Scan cycle considerations
The `control.plc_cycle_time_ms` in metadata.yml indicates the expected PLC scan cycle. Simulation should respect this timing.

Key points:
- Simulation timestep should be <= PLC cycle time
- Signal changes should be sampled at PLC cycle boundaries
- Jitter tolerance is defined in `interface.yml` under `timing.max_jitter_ms`

## Integration patterns

### Direct mapping
Map MDSim signals 1:1 to PLC I/O. This is the simplest approach for basic devices.

### Gateway pattern
Use a middleware layer that reads MDSim device definitions and auto-generates PLC variable tables. This scales better for large device libraries.

### OPC UA bridge
Expose MDSim signals as OPC UA nodes. The `plc_address` field can be used as the browse path or mapped to a namespace.

## Example: Siemens TIA Portal
1. Read `interface.yml` for signal definitions
2. Create a DB with matching variable names and types
3. Map `plc_address` values to HW addresses
4. Use `timing.response_time_ms` to configure watchdog timers
