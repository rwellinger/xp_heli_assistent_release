### Welly's Heli Assistent for X-Plane 12

Native plugin for **macOS (Apple Silicon and Intel)** and **Windows**. Flies the helicopter controls you hand to it, each axis on its own, in three levels: Full, Natural and Light.

### What's New in v1.2.0

  - **Handover to the helicopter's own autopilot, and back** ([#1](https://github.com/rwellinger/xp_heli_assistent_release/issues/1)) — for the **Airbus EC135**. One button replaces switching the assistant off with BYPASS, which made the helicopter lose control for a moment.
    - **Set it up** — put `xp_heli_assistent/assist/autopilot_handover` on a joystick button, or use **To AP** in the assistant window. Keep BYPASS on its own button for emergencies.
    - **To the autopilot** — press the button, switch the AP on, then select **HDG** or **NAV** and **ALT** or **V/S**. The cyclic goes over slowly. Match the lever and centre the pedals to take them: the EC135's autopilot flies neither.
    - **Back to the assistant** — press again, then switch off the AP's height or speed mode, then the AP.
    - **Hand over on a height mode first, then change to IAS** — with IAS the autopilot holds only the speed, and the height depends on your collective lever.
  - The status line and messages over the sim tell you each step. See *Handing over to the autopilot* in the built-in help.

### Known Limitations

  - The handover has been flown in **Full** on macOS only. Natural, Light and Windows are still to be tested.
  - On other helicopters with an autopilot or stability system, switch that system off before using the assistant.

### Installation

  Unzip into `<X-Plane 12>/Resources/plugins/` (or `xplaunchData/Plugins/` with XLauncher), or update with the **SkunkCrafts Updater**. Your own settings live in `Output/preferences/xp_heli_assistent/` and survive both. On macOS, see the README in the ZIP for clearing the quarantine flag.
