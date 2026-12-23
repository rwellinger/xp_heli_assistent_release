### Welly's Heli Assistent for X-Plane 12

Native plugin for **macOS (Apple Silicon and Intel)** and **Windows**. Flies the helicopter controls you hand to it, each axis on its own, in three levels: Full, Natural and Light.

### What's New in v1.3.1

**Recommended for everyone who flies in Full**, above all if you take off from or land on slopes.

  - **Fixed: in Full, the cyclic assistance pushed against the ground.** It tried to fly the hover attitude while the helicopter was still standing. On a slope this could jerk the helicopter up when you switched the assistant on, and keep it propped up after landing until you switched it off.
    - **On the ground the stick is now directly yours** while the skids or wheels carry the weight. The assistant fades in as the helicopter gets light and fades out after touchdown.
    - **You may notice a little more drift at lift-off.** Raise the lever smoothly and leave the stick centred for an ordinary lift-off.
  - **Fixed: the helicopter could turn on the ground** with the tail rotor and cyclic assistance both on and the collective lever down. The tail rotor assistance no longer adds pedal in the wrong direction while the skids or wheels carry the weight.
  - **New: the collective is handed back when the engine stops driving the rotor.** The height hold used to keep pulling and use up the rotor speed you need to get down. The status line now shows **ROTOR LOW - LOWER THE LEVER** in red; lower the lever at once. The collective assistance stays off until the rotor speed is back.
  - **Fixed: the assistant's published state was undefined while it was idle.** An aircraft script that reads it could take the assistant for active.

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
