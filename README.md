# Pulso

Audio mixer in Lyn, with a window and a terminal. The window is cobalt on white. The terminal uses platinum-mono boxes.

Outputs, inputs, and streams share one mixer, separated by section tags. The output spectrum sits above the list, and volume moves with faders.

This is not a 1:1 clone of CAVA, PulseMixer, or btop.

## Run

```bash
bash ~/Proyectos/pulso/run.sh
```

`~/Projects/pulso/run.sh` points at the same place.

`run.sh` places the window on workspace 5 silently, without focus. If Pulso is already open, it does not start a second copy.

```bash
bash ~/Proyectos/pulso/run.sh tui
```

Headless:

```bash
LYN_GUI=dump LYN_GUI_DIR=/tmp/pulso_gui LYN_PULSO_SMOKE=/tmp/pulso \
  lyn /datos/Proyectos/pulso/pulso.lyn
LYN_PULSO_TUI=dump lyn /datos/Proyectos/pulso/pulso.lyn tui
```

## Controls

Window and terminal:

- `1` `2` `3` : jump to Outputs, Inputs, or Streams
- In the window, the Outputs, Inputs, and Streams tags jump to that section
- Arrows : change row and move volume
- `M` : mute
- `D` : default device
- `O` : show or hide monitor sources
- `R` : reload
- `Q` : quit

In the window, drag the fader. **Monitors** shows `.monitor` sources.

## Backend

Device reads and writes use `pactl`. The spectrum comes from `pw-cat` on the output monitor. Those are foreign programs: kit **TAINTED** until `verify_gate`. The logic and every pixel are in `pulso.lyn`.
