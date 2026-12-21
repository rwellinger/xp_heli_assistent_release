### Welly's Heli Assistent for X-Plane 12

Native plugin for **macOS (Apple Silicon and Intel)** and **Windows**. Flies the helicopter controls you hand to it, each axis on its own, in three levels: Full, Natural and Light.

### What's New in v1.3.0

  - **The flight recorder is no longer part of the assistant.** It is now a separate plugin, *Welly's Dataref Recorder* (`xp_dataref_recorder`), which is not included in this download. You only need it if you record flights for analysis. How the assistant flies has not changed.
    - **Removed** — the commands `xp_heli_assistent/record/...` (start/stop, marker, manoeuvre label). A key or button bound to one of them does nothing any more.
    - **Your existing logs stay** where they are, in `Output/xp_heli_assistent/`.
    - **With the recorder installed** — the assistant supplies its data to it, along with a ready-made configuration, `heli_assistent`. New logs go to `Output/xp_dataref_recorder/`.

### Known Limitations

  - The autopilot handover has been flown in **Full** on macOS only. Natural, Light and Windows are still to be tested.
  - On other helicopters with an autopilot or stability system, switch that system off before using the assistant.

### Installation

  Unzip into `<X-Plane 12>/Resources/plugins/` (or `xplaunchData/Plugins/` with XLauncher), or update with the **SkunkCrafts Updater**. Your own settings live in `Output/preferences/xp_heli_assistent/` and survive both. On macOS, see the README in the ZIP for clearing the quarantine flag.
