# Core Concepts

## Device package
A device package is a self-contained folder that describes one physical device. It separates concerns into distinct files:
- **Identity and physics** in `metadata.yml`
- **I/O contract** in `interface.yml`
- **Collision and motion model** in `physics.mjcf`

## I/O contract
The I/O contract defines the signals a PLC sends to the device (inputs) and the signals the device sends back (outputs). This is the core integration point between simulation and control logic.

Signals have:
- A name (snake_case)
- A data type (boolean, float32, int32)
- A PLC address (free-form, vendor-specific)

## Physics separation
MDSim uses MuJoCo MJCF for physics because it is open, XML-based, and widely supported. The MJCF file defines geometry, joints, and optionally actuators.

MDSim does NOT require full closed-loop control in MJCF. The physics file provides collision geometry and motion primitives. Control logic lives in the PLC or simulation harness.

## Behavioral contracts
Behavioral contracts describe timing guarantees and fault behavior. For example: "extend command reaches extended limit within 80 ms +/- 5 ms." These are documented in device READMEs and in `docs/05-behavioral-contracts.md`.

## Vendor neutrality
MDSim is vendor-neutral. PLC addresses are free-form strings. The spec does not mandate any particular PLC vendor, simulator, or runtime.
