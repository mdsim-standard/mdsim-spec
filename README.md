# MDSim (Manufacturing Device Simulation Standard)

MDSim is an open, vendor-neutral **device model standard** for manufacturing automation.

## Why
Virtual commissioning and digital twin teams repeatedly rebuild the same devices (clamps, grippers, sensors) because vendors rarely provide a portable, simulation-ready "virtual device" format.

MDSim defines a simple device package:
- **metadata.yml** (identity + physical + timing basics)
- **interface.yml** (I/O signals + timing contracts)
- **physics.mjcf** (portable physics + collisions, MuJoCo MJCF)
- optional **datasheet.yml** (structured datasheet fields)
- **README.md** (human docs)

## Repos
- **Spec:** this repo
- **Device library:** https://github.com/mdsim-standard/mdsim-devices
- **Tools:** https://github.com/mdsim-standard/mdsim-tools

## Quick start (read-only)
Browse examples here:
- `./examples/festo_pneumatic_clamp_dhps32`
- `./examples/schunk_gripper_pgn_plus`
- `./examples/conveyor_section`

## Status
- Spec: **v0.1 draft**
- Focus: standard file layout, I/O contract, minimal MJCF conventions, validation-ready structure.

## Contributing
See `CONTRIBUTING.md`. Start by submitting a device using the issue template.
