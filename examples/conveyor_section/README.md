# Conveyor Section

## Description
A simple motorized conveyor section with a single drive drum. The drum rotates via a hinge joint to move items along the belt.

## Signals
| Name         | Direction | Type    | Address | Description          |
|-------------|-----------|---------|---------|---------------------|
| motor_enable | Input     | boolean | Q0.0    | Enable conveyor motor |
| running      | Output    | boolean | I0.0    | Motor running feedback |

## Timing
- Response time: 20 ms
- Max jitter: 5 ms

## Behavioral contract
- Motor enable -> running feedback within 20 ms +/- 5 ms
- Motor disable -> running = false within 150 ms (deceleration)

## Limitations
- Single drum model; no belt physics
- No load sensing
- Speed is not variable (on/off only in this model)
