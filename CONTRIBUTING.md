# Contributing to MDSim

## Ways to contribute
1. Submit a device model to the device library repo.
2. Improve the spec docs.
3. Improve tooling in mdsim-tools.

## Device submission checklist
- Folder contains: metadata.yml, interface.yml, physics.mjcf, README.md
- YAML parses cleanly
- physics.mjcf is valid XML
- README explains intended I/O behavior and limitations
- If you have a datasheet, include a link and/or datasheet.yml

## Process
- Open an issue using the "Device Submission" template.
- Create a PR in https://github.com/mdsim-standard/mdsim-devices with the device folder.
- Maintainers review for schema + sanity + portability.
