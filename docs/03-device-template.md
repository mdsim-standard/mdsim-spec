# Device Template

Copy this skeleton to start a new device.

## Folder structure
```
my_device/
  metadata.yml
  interface.yml
  physics.mjcf
  README.md
```

## metadata.yml
```yaml
device:
  name: "My Device"
  manufacturer: "My Company"
  model_number: "DEV-001"
  version: "1.0.0"
physical:
  mass_kg: 1.0
  dimensions_mm: [100, 100, 100]
control:
  plc_cycle_time_ms: 10
  response_time_ms: 10
```

## interface.yml
```yaml
signals:
  inputs:
    - name: "activate"
      description: "Activate the device"
      type: "boolean"
      plc_address: "Q0.0"
  outputs:
    - name: "active"
      description: "Device is active"
      type: "boolean"
      plc_address: "I0.0"
timing:
  response_time_ms: 10
  max_jitter_ms: 2
```

## physics.mjcf
```xml
<?xml version="1.0"?>
<mujoco model="my_device">
  <compiler angle="radian" inertiafromgeom="true"/>
  <option timestep="0.002"/>
  <worldbody>
    <body name="base" pos="0 0 0">
      <geom type="box" size="0.05 0.05 0.05" mass="1.0"/>
    </body>
  </worldbody>
</mujoco>
```

## README.md
```markdown
# My Device

## Description
Brief description of the device.

## Signals
| Name     | Direction | Type    | Address | Description        |
|----------|-----------|---------|---------|-------------------|
| activate | Input     | boolean | Q0.0    | Activate device    |
| active   | Output    | boolean | I0.0    | Device is active   |

## Timing
- Response time: 10 ms
- Max jitter: 2 ms

## Limitations
- Physics model is simplified
```
