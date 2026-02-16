# MDSim Specification v0.1 (Draft)

## 1. Device package
A device is a folder containing at minimum:
- `metadata.yml`
- `interface.yml`
- `physics.mjcf`
- `README.md`

Optional:
- `datasheet.yml`
- `examples/` (PLC snippets, MuJoCo snippet, etc.)

## 2. metadata.yml (required)
Purpose: identity + physical properties + baseline timing.

Required keys:
- `device.name`
- `device.manufacturer`
- `device.model_number`
- `device.version`

Recommended keys:
- `physical.mass_kg`
- `physical.dimensions_mm`
- `control.plc_cycle_time_ms`
- `control.response_time_ms`

## 3. interface.yml (required)
Purpose: PLC-facing I/O contract and timing/jitter expectations.

Top-level:
- `signals.inputs[]` (commands from PLC)
- `signals.outputs[]` (feedback to PLC)
- `timing.response_time_ms`
- `timing.max_jitter_ms`

Signal fields:
- `name` (snake_case)
- `description`
- `type` one of: boolean | float32 | int32
- `plc_address` free-form string (vendor mapping lives outside spec)

## 4. physics.mjcf (required)
Purpose: portable collisions + motion primitives.
Rules:
- Must be valid XML.
- Must define a `<mujoco model="...">`.
- Prefer simple, stable primitives (box/cylinder) and hinge/slide joints.
- Keep actuators optional; MDSim does not require closed-loop control in MJCF.

## 5. Behavioral contracts (recommended)
Put "what must be true" in `docs/05-behavioral-contracts.md` and reference from device README.
Example:
- "Extend command -> extended limit within 80 ms ± 5 ms"
- "Simultaneous extend+retract -> fault or blocked"

## 6. Versioning
- Spec versions: v0.x can change
- Devices: `device.version` is per-device semantic version.
