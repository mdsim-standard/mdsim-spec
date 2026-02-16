# Getting Started with MDSim

## What is MDSim?
MDSim is a standard folder layout for describing manufacturing devices in a way that simulators, digital twins, and virtual commissioning tools can consume.

## Device folder structure
A valid device folder contains at minimum:
```
my_device/
  metadata.yml    # identity, physical properties, timing
  interface.yml   # PLC I/O signals, timing contracts
  physics.mjcf    # MuJoCo MJCF physics model
  README.md       # human-readable description
```

Optional files:
- `datasheet.yml` - structured datasheet fields
- `examples/` - PLC code snippets, MuJoCo scripts

## Validating a device
Install mdsim-tools and run:
```bash
pip install -e path/to/mdsim-tools
mdsim validate path/to/my_device
```

The validator checks:
- All required files exist
- YAML files parse correctly
- physics.mjcf is valid XML

## Next steps
- Read `01-core-concepts.md` for the design philosophy
- Browse `../examples/` for reference devices
- See `03-device-template.md` for a copy/paste skeleton
