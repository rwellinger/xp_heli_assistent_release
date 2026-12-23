# XFER Design Airbus H145 (freeware v0.9.1 for X-Plane 11.55), being ported to X-Plane 12
# by the author of this plugin: the aircraft's own repository, commit eba7491 (xlua 1.5.0r1,
# decompiled Lua sources). A port in progress — when its .acf or scripts change, the
# readings below may no longer hold: re-check before blaming the plugin.
#
# Twin turbine with FADEC, four-blade main rotor, Fenestron (modelled as a conventional
# prop 1 with ten blades).
#
# Read from a running X-Plane 12 over the Web API on 2026-12-19, on the skids with the rotor
# at 379.6 RPM (design 390, 97 %), lever down, 2917 kg, runway 14.
#
# ── The add-on ───────────────────────────────────────────────────────────────
# xlua scripts, readable. Only one touches a control: H145.ap.lua, collective_axis_logic()
# in after_physics. With its VS mode on (XFER/h145/ap/vs = 1) it raises
# override_prop_pitch and drives POINT_pitch_deg_use[0] itself; with VS off it writes
# override_prop_pitch = 0 in EVERY frame — the R44's pattern. That is why this profile
# wrote the collective without the flag until 2026-12-19; now behind it (below).
# The add-on's AFCS (AP1/AP2/BKUP) is indication only; the flying is X-Plane's autopilot
# (autopilot_on, roll_status/pitch_status). As found: every sim/operation/override/* 0,
# autopilot_on 0, servos_on 0, XFER/h145/ap/vs 0.
#
# ── From the .acf ────────────────────────────────────────────────────────────
#   acf/_ICAO              EC45
#   _prop/0/_prop_dir      +1     -> left pedal, NEGATIVE yaw.torque_per_collective
#   acf/_tail_with_coll    0      -> the sign rule applies (tail blade stayed at 6.99 deg
#                                    under collective in the write test)
#   acf/_rotor_mi_rat      0.10   -> the lowest in the fleet; inner_kp is swept anyway
#   _prop/0 pitch          0 .. 14.5 deg since xfer-design-h145 7603099 (2026-12-20). It was
#                          0 .. 12 deg for every measurement of 2026-12-19 below: a collective
#                          figure x from those flights reads x * 12 / 14.5 today.
#   _prop/1 pitch          -16 .. 29.8 deg (Fenestron), 6.95 deg with the pedal centred
#   _prop/0/_des_rpm_prp   390    -> 379.6 on the skids
#   two engines, two props; empty 3951 lb (1792 kg), max 8157 lb (3700 kg); Vne 150 kt
#
# ── Ground tests 2026-12-19, on the skids, hands off ─────────────────────────
# probe_aircraft.py --write-test. Pedal -0.6: value held 100 % of passes, yaw rate
# -50.9 deg/s on the skids — the largest in the fleet (UH-60M -26.5). Collective: a 3 s
# hold of prop_ratio[0] = 0.15 moved the blade 0 -> 1.80 deg (0.15 x 12, linear), torque
# 92 -> 173 Nm, no lift.
#
# Not yet checked: the Fenestron blade and total_heading_ratio at +-0.6 pedal under
# override_joystick_heading (needed before the flag, #75).

name      = XFER Airbus H145
acf_match = XFER Design H145
icao      = EC45

# ── Constants ────────────────────────────────────────────────────────────────
# First hover with the plugin, Full: 2026-12-19 18:50 (laptop-thrustmaster, fm 4), OGE at
# 15.6 m (51 ft), wind 0, 2916 kg, DA 526 m. Medians over 30..53 s, after a pedal turn.
# The slope from 2026-12-19 22:53 (below).
# Zero means "not measured".

# Hover collective, a state not a property (weight, density altitude). 0.5605 in the 18:50
# hover (2916 kg, pitch integrator at its limit); 0.555 (0.5534..0.5579, falling with the fuel
# burn) learned over the 19:12 hover at 2898..2878 kg, DA 529 m, OGE at 19.2 m. The generic
# 0.40 put the Full lever band 0.16 low: the 18:55 lift-off climbed to 67 m unasked.
# Converted, not re-flown: 0.555 * 12 / 14.5 = 0.459, the same 6.66 deg of blade. Agrees with
# the 0.4210 (6.1 deg) learned at 2509 kg on 2026-12-20, on the 14.5 deg range. The stale 0.555
# asked for 8.0 deg; on 2026-12-21 the pilot was thrown back up close to the ground with the
# collective axis on, and not with it off. That this value is the cause still needs a flight.
const collective.hover_collective = 0.459

# The anchor half of the feedforward pair, from the same hovers: -0.110 (18:50), -0.109
# (19:12), left pedal as the sign rule says; -0.112 at 22:53.
const yaw.hover_pedal = -0.110

# Torque slope, 2026-12-19 22:53 (laptop-thrustmaster, fm 4), OGE at 150..165 m, wind 0,
# 2910 kg, DA 511 m, yaw damper on, no forward speed. The hand sweep with the altitude hold
# off spanned only 0.545..0.584, so the regression runs over the medians of six steady
# segments of the same flight, 0.523..0.643 (pedal / collective):
#   descent 1.5 m/s 0.5232 -0.0988 | sweep low  0.5451 -0.1058 | hover 2 0.5657 -0.1120
#   hover           0.5667 -0.1122 | sweep high 0.5843 -0.1175 | climb 4 0.6434 -0.1341
#   -> pedal = -0.292 * collective + 0.054, r = -1.000. The hand sweep alone: -0.305, r -0.988.
# Negative as prop_dir +1 says, like the EC135. The line hits the hover pedal at 0.567.
# Extrapolated to collective 0 it asks for +0.05 on the skids, where the unanchored constant
# -0.110 turned the aircraft left at 3.5..4.4 deg/s (22:49, 22:53). Checked 23:03: +0.049
# on the skids, yaw rate 0.00 for 16 s.
# Per unit of collective, so converted to the 14.5 deg range: -0.292 * 14.5 / 12 = -0.353.
const yaw.torque_per_collective = -0.353

# The pitch integrator stood at the generic limit of 5.0 deg for the whole 18:50 log: the
# hover needs more. 8.0 as on the S-76, UH-60M, AS350, B206 and Lama.
const cyclic.integral_limit_deg = 8.0

# Inner cyclic gain, swept 2026-12-19 (laptop-thrustmaster, fm 4), OGE at 31 m, wind 0,
# hands off, 2875 kg, DA 541 m, steps of 0.005..0.010:
#   kd 0.020 (21:56): quiet all the way to the slider's end at 0.30 (rate sigma <= 0.05 deg/s).
#   kd 0     (22:00): roll rate sigma 0.02..0.08 deg/s to 0.20, 0.14 at 0.21 and growing,
#                     13.3 deg/s at 0.22 (roll sigma 1.1 deg), period 0.5 s. Onset rising 0.21.
#                     Stepped back down, the ring died at 0.18 (pilot's reading; the log of
#                     the way down was not closed when this was written).
# It is the ROLL axis alone; pitch stayed at 0.02..0.30 deg/s. 0.18 / 1.29 = 0.14, at kd 0.
# The trims below hang on this gain; measured again at 0.14 (23:05).
const cyclic.inner_kp = 0.14

# Inner D, 2026-12-19 22:53: at kd 0 the roll axis rang in the descent at 1.5 m/s with no
# forward speed (VRS limit), 207..224 s: period 0.6 s, roll rate +-3 deg/s, roll +-0.27 deg,
# a standing limit cycle; the hover at the same gain was calm (0.01 deg/s). The 0.21 / 0.14
# margin of the hover sweep is gone in the rotor's own downwash. 0.005 at 224.4 s, 0.010 at
# 225.2 s: gone within a second (0.00 deg/s to the touchdown). The 21:56 sweep was quiet at
# kd 0.020 up to inner_kp 0.30. The trims hang on inner_kp, not on kd.
const cyclic.inner_kd = 0.010

# Trims and attitudes, the cold start: states, and the trims hang on inner_kp (measured at
# the generic 0.060, kd 0 and 0.010; measure again after the sweep). 19:12 hover, 4 min
# settled, wind 0: trim +5.538 / -4.133, attitude +4.97 / -4.59; the learner wrote the same
# every 30 s (5.5378..5.5380 / -4.141..-4.130).
# The pitch trim is also the centre of every pitch limit (#78). Without it the 19:17 stop from
# 60 kt flared against 0 + 7.5 = 7.5 deg, 2 deg above the hover need, and took 57 s at
# 0.53 m/s^2. Without any preload the 18:55 lift-off drifted 4 kt within 3 s.
# Again at inner_kp 0.14, kd 0.010: 2026-12-19 23:05, OGE at 31 m, wind 0, 2911 kg, DA 542 m,
# 30 s settled (32..62 s): LEARNED trim +5.113 / -4.458, attitude +4.84 / -4.62, collective
# 0.562. The pitch droop went from 0.57 deg at 0.060 to 0.27 (about 1/kp, as expected).
# The learner's file afterwards read 5.44 / -3.58: written at 23:11, after the log, in the
# hover after the stop from 119 kt (trims still moving at the log's end, 6.40 / -3.77) — the
# same as at 19:17. Not taken.
const cyclic.hover_trim_long     = 5.11
const cyclic.hover_trim_lat      = -4.46
const cyclic.hover_attitude_long = 4.84
const cyclic.hover_attitude_lat  = -4.62

# The hold's floor is hover_collective - max_offset. With the generic 0.35 that is 0.205
# (2.5 deg of blade), and the 21:41 stop from 99 kt sat on it from 168 to 180 s: flare
# 11.6 deg, climb up to 3.8 m/s, +51 m (168 ft) with the target climb at 0. 0.55 puts the
# floor near the 0 deg stop — the S-76's reasoning (0.60 there). To be re-flown.
# Converted to the 14.5 deg range: 0.55 * 12 / 14.5 = 0.455, the floor stays at 0.06 deg.
const collective.max_offset = 0.455

# Where translational lift goes: assistant_check.py power over the 7 logs of 2026-12-19
# (level, above 15 m): 0.552 at 7 m/s, 0.514 at 9, 0.461 at 10, 0.392 at 11, 0.366 at 12 —
# a slope over 8..12 m/s, not a step. The tool's starting value; MD 902 9/9, B206 6/8.
const collective.assist_lift_lost_below_ms = 9.0
const collective.assist_lift_lost_lead_ms  = 8.0

# Design rotor speed, the yardstick of the rig check's overspeed line (#47). NOT the .acf's
# _des_rpm_prp 390: 379.6 (379.6..379.7) governed in the 18:50 hover, 379.6 on the skids.
const rotor.design_rpm = 380

# Main rotor diameter: where ground effect ends for the assistant's lever band (#54).
# From .acf _blad/0/_semilen_SEG 17.71 ft, times two.
const rotor.diameter_m = 10.80

# ── Pilot controls ───────────────────────────────────────────────────────────
bind cyclic_pitch = sim/cockpit2/controls/yoke_pitch_ratio   | clamp -1 1
bind cyclic_roll  = sim/cockpit2/controls/yoke_roll_ratio    | clamp -1 1
bind pedal        = sim/cockpit2/controls/yoke_heading_ratio | clamp -1 1
# The blade angle, mapped back onto 0..1 over acf_min_pitch[0]..acf_max_pitch[0].
# prop_ratio_all is the mean over both rotors and reads 0.25 with the lever down
# (prop_ratio [0.0, 0.50]).
bind collective   = sim/flightmodel2/engines/prop_pitch_deg[0] | units blade_pitch_deg | clamp 0 1

# ── Autopilot (handover, xp_heli_assistent_release#1) ────────────────────────
# X-Plane's own autopilot. Read 2026-12-20 on the skids, rotor turning, one button at a
# time: AP1/AP2/BKUP alone change nothing here (the add-on's indication only); HDG gives
# servos_on 1, heading_status 2; ALT altitude_hold_status 2; VS vvi_status 2 (ALT off);
# IAS speed_status 2 — the EC135's values. VS engages X-Plane's V/S
# (vertical_speed_pre_sel): XFER/h145/ap/vs and override_prop_pitch stayed 0. No cockpit
# object writes XFER/h145/ap/vs, so the script's collective coupling (header) is not
# reachable from the panel. Not flown with the plugin yet.
bind autopilot_servos   = sim/cockpit2/autopilot/servos_on
bind autopilot_heading  = sim/cockpit2/autopilot/heading_status
bind autopilot_nav      = sim/cockpit2/autopilot/nav_status
bind autopilot_altitude = sim/cockpit2/autopilot/altitude_hold_status
bind autopilot_vvi      = sim/cockpit2/autopilot/vvi_status
bind autopilot_speed    = sim/cockpit2/autopilot/speed_status

# ── Rates and attitude ───────────────────────────────────────────────────────
bind roll_rate_deg_s  = sim/flightmodel/position/P
bind pitch_rate_deg_s = sim/flightmodel/position/Q
bind yaw_rate_deg_s   = sim/flightmodel/position/R
bind sideslip_deg     = sim/flightmodel/position/beta

bind pitch_deg   = sim/flightmodel/position/theta | clamp -90 90
bind roll_deg    = sim/flightmodel/position/phi   | clamp -180 180
bind heading_deg = sim/flightmodel/position/psi

# ── Position and motion ──────────────────────────────────────────────────────
bind vertical_speed_ms = sim/flightmodel/position/vh_ind
bind altitude_agl_m    = sim/flightmodel/position/y_agl
bind altitude_msl_m    = sim/flightmodel/position/elevation
# #76: never-exceed speed from the .acf (P acf/_Vne_kts).
bind indicated_airspeed_kt = sim/flightmodel/position/indicated_airspeed
const airframe.vne_kt = 150
bind velocity_east_ms  = sim/flightmodel/position/local_vx
bind velocity_south_ms = sim/flightmodel/position/local_vz
bind position_east_m   = sim/flightmodel/position/local_x
bind position_south_m  = sim/flightmodel/position/local_z

# ── Engine and rotor ─────────────────────────────────────────────────────────
# Index 0 is the first of two turbines; the torque is that engine's share.
bind rotor_rpm        = sim/cockpit2/engine/indicators/prop_speed_rpm[0]
bind engine_rpm       = sim/cockpit2/engine/indicators/engine_speed_rpm[0]
bind engine_torque_nm = sim/cockpit2/engine/indicators/torque_n_mtr[0]
bind throttle         = sim/cockpit2/engine/actuators/throttle_ratio[0] | clamp 0 1
# Turbines: manifold pressure reads ambient (29.92) and stays unbound.

# Collective: blade angle on index 0 behind override_prop_pitch (#71, #75), the R44's route.
# Before 2026-12-19 it went through prop_ratio[0] without the flag (held 100 % in the write
# test), and the 22:30 and 22:37 logs showed #71 at its worst: a lever moved slowly gives a
# new 8-bit step in every frame, so the rotor flew on the lever for seconds (3..15 s at
# 22:30, command 0.63 -> 0.03 against a lever of 0.98 -> 0.74, overspeed 105 %).
# The script lowers the flag in after_physics with VS off; the plugin raises it again before
# every flight model (reassert_owned) and judges the axis by the blade, not the flag. The
# flag freezes the Fenestron too; the plugin writes it from total_heading_ratio with the
# sign of prop_dir[0] (+1): blade = 6.9 - pedal x 22.9 deg (range -16..29.8).
# Ground test 2026-12-19 22:45, rotor turning, total_heading_ratio against prop_pitch_deg[1]:
# -0.81 -> 25.60 (25.40), -0.58 -> 20.26 (20.15), -0.28 -> 13.18 (13.20), +0.01 -> 6.43
# (6.58), +1.0 -> -16.00 (-16.00, the stop). Linear within 0.2 deg.
# Flown 22:53 (laptop-thrustmaster): 6381 hold frames, 319 with the lever moving, none off
# the command by more than 0.017; one "flag lowered by the aircraft" at the lift-off, raised
# again before the flight model. Simulator rig still to fly before the merge.
write collective = sim/flightmodel/engine/POINT_pitch_deg_use[0] | units blade_pitch_deg | flag sim/operation/override/override_prop_pitch
