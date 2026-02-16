# Festo Pneumatic Clamp DHPS-32

## Description
Simplified simulation model of a Festo DHPS-32 pneumatic parallel clamp. This model represents the basic extend/retract motion of the clamp jaws.

## Signals
| Name             | Direction | Type    | Address | Description             |
|------------------|-----------|---------|---------|------------------------|
| command_extend   | Input     | boolean | Q0.0    | Extend clamp jaws       |
| command_retract  | Input     | boolean | Q0.1    | Retract clamp jaws      |
| limit_extended   | Output    | boolean | I0.0    | Extended limit reached   |
| limit_retracted  | Output    | boolean | I0.1    | Retracted limit reached  |

## Timing
- Response time: 10 ms
- Max jitter: 2 ms
- Extend time: ~80 ms
- Retract time: ~60 ms

## Behavioral contract
- Extend command -> extended limit within 80 ms +/- 5 ms
- Retract command -> retracted limit within 60 ms +/- 5 ms
- Simultaneous extend + retract -> retract wins

## Limitations
- Physics model is a simplified single-axis slider, not a true parallel gripper
- No pressure modeling; assumes nominal operating pressure (6 bar)
- Force output is not modeled in MJCF
