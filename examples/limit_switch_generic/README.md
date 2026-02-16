# Limit Switch (Generic)

## Description
A generic normally-open limit switch for position detection. The switch outputs a binary signal indicating whether an object is in contact with the switch actuator.

In simulation, the switch state is determined by contact detection or position thresholds defined in the simulation harness.

## Signals
| Name          | Direction | Type    | Address | Description              |
|--------------|-----------|---------|---------|--------------------------|
| switch_active | Output    | boolean | I0.0    | Switch activated (closed) |

## Timing
- Response time: 2 ms
- Max jitter: 1 ms

## Behavioral contract
- Object contacts switch -> switch_active = true within 2 ms
- Object leaves switch -> switch_active = false within 2 ms
- Bounce time: < 1 ms (debounced)

## Limitations
- No mechanical actuator modeled in MJCF (simple box geometry)
- Contact detection must be handled by simulation harness
- Assumes ideal debouncing
