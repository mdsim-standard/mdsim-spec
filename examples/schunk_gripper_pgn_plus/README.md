# Schunk PGN-plus-80 Gripper

## Description
Simplified simulation model of a Schunk PGN-plus-80 parallel gripper. Two jaws slide symmetrically to grip parts.

## Signals
| Name         | Direction | Type    | Address | Description            |
|-------------|-----------|---------|---------|------------------------|
| command_close | Input    | boolean | Q0.0    | Close gripper jaws      |
| command_open  | Input    | boolean | Q0.1    | Open gripper jaws       |
| part_gripped  | Output   | boolean | I0.0    | Part detected           |
| jaws_open     | Output   | boolean | I0.1    | Jaws fully open         |

## Timing
- Response time: 15 ms
- Max jitter: 3 ms
- Close time: ~50 ms
- Open time: ~40 ms

## Behavioral contract
- Close command -> part_gripped within 50 ms if part present
- Open command -> jaws_open within 40 ms
- Simultaneous open + close -> open wins (safety)

## Limitations
- No force feedback modeled
- Part detection is conceptual (no contact sensor in MJCF)
- Symmetric jaw motion only
