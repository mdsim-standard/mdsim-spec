# File Format Reference

## YAML conventions
- Use `.yml` extension (not `.yaml`)
- UTF-8 encoding
- No tabs; use 2-space indentation
- Keep keys lowercase with underscores

## metadata.yml required keys
```yaml
device:
  name: "Device Name"
  manufacturer: "Vendor"
  model_number: "MODEL-123"
  version: "1.0.0"
```

## metadata.yml recommended keys
```yaml
physical:
  mass_kg: 2.5
  dimensions_mm: [100, 50, 75]
control:
  plc_cycle_time_ms: 10
  response_time_ms: 10
```

## interface.yml structure
```yaml
signals:
  inputs:
    - name: "command_name"
      description: "What this signal does"
      type: "boolean"
      plc_address: "Q0.0"
  outputs:
    - name: "feedback_name"
      description: "What this signal reports"
      type: "boolean"
      plc_address: "I0.0"
timing:
  response_time_ms: 10
  max_jitter_ms: 2
```

## physics.mjcf rules
- Must be valid XML
- Root element: `<mujoco model="...">`
- Use simple primitives: box, cylinder, sphere
- Use hinge joints for rotation, slide joints for linear motion
- Actuators are optional

## datasheet.yml (optional)
Free-form structured data from the vendor datasheet. No required schema yet.
