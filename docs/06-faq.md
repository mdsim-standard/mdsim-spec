# FAQ

## Is MuJoCo required?
No. MDSim uses MuJoCo MJCF as the physics file format because it is XML-based, open, and widely supported. You do not need MuJoCo installed to create or validate device packages. The validator only checks that physics.mjcf is valid XML.

## Can I use a different physics engine?
The spec requires an MJCF file for portability. You may also include additional physics formats (e.g., URDF, SDF) alongside the MJCF file, but they are not validated by the standard tools.

## How strict is the spec?
v0.1 is intentionally minimal. Required files must exist and parse correctly. Required keys in metadata.yml must be present. Beyond that, the spec is flexible.

## Can I add custom fields to YAML files?
Yes. The spec defines required and recommended keys. You may add any additional keys. Future versions may define a formal JSON Schema.

## What about CAD files?
MDSim v0.1 focuses on simulation-ready models, not CAD. You may include CAD files in your device folder, but they are not part of the spec.

## How do I handle multi-axis devices?
Use multiple joints in your MJCF file. Each axis should have its own joint and corresponding signals in interface.yml.

## What about pneumatic/hydraulic systems?
Model the end effector motion (extend/retract). Fluid dynamics are outside the scope of MJCF. Use behavioral contracts to define pressure-dependent timing.

## Is this related to AutomationML or OPC UA?
MDSim is complementary. It focuses on the simulation model and I/O contract. Future versions may define mappings to AutomationML or OPC UA information models.

## Who maintains this?
MDSim is a community-driven open standard. See CONTRIBUTING.md for how to get involved.
