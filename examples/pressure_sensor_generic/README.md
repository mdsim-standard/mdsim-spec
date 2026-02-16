# Pressure Sensor (Generic)

## Description
A generic pressure sensor stub for simulation. This device does NOT measure real pressure in MuJoCo. It serves as a placeholder to define the I/O interface for a pressure sensor in the simulation environment.

In simulation, pressure values must be injected by the simulation harness based on the system model (e.g., pneumatic circuit simulation).

## Signals
| Name         | Direction | Type    | Address | Description                |
|-------------|-----------|---------|---------|---------------------------|
| pressure_bar | Output    | float32 | IW0     | Current pressure reading   |
| pressure_ok  | Output    | boolean | I0.0    | Pressure within range      |

## Timing
- Response time: 5 ms
- Max jitter: 1 ms

## Limitations
- **This is a stub.** The MJCF file defines only the physical geometry of the sensor body.
- Pressure values must be provided externally by the simulation environment.
- No fluid dynamics are modeled.
