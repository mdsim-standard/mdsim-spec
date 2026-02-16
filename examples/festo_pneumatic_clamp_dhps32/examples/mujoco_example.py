"""MuJoCo example for Festo DHPS-32 clamp.

Loads the physics.mjcf model and runs a simple extend/retract cycle.
Requires: pip install mujoco
"""

import os
import sys


def main():
    try:
        import mujoco
        import mujoco.viewer
    except ImportError:
        print("MuJoCo Python package not installed.")
        print("Install with: pip install mujoco")
        print("Then re-run this script.")
        sys.exit(1)

    mjcf_path = os.path.join(os.path.dirname(__file__), "..", "physics.mjcf")
    model = mujoco.MjModel.from_xml_path(mjcf_path)
    data = mujoco.MjData(model)

    print(f"Model: {model.name}")
    print(f"Joints: {model.njnt}")
    print(f"Bodies: {model.nbody}")
    print(f"Timestep: {model.opt.timestep}")

    # Simulate 1 second
    steps = int(1.0 / model.opt.timestep)
    for i in range(steps):
        mujoco.mj_step(model, data)

    print(f"Simulated {steps} steps (1.0 s)")
    print(f"Final joint position: {data.qpos[0]:.4f}")


if __name__ == "__main__":
    main()
