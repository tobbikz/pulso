# Pulso

Terminal audio mixer in Lyn. The screen is drawn with `std/tui.lyn`: layout, Block, Tabs, spectrum, and Scrollbar. Each mixer row keeps the name, mute, fader, and percent in the same columns.

Outputs, inputs, and streams share one mixer, separated by section tags. The output spectrum sits above the list, and volume moves with faders.

This is not a 1:1 clone of CAVA, PulseMixer, or btop.

## Run

```bash
bash /datos/Proyectos/pulso/run.sh
```

Headless:

```bash
LYN_ROOT=/datos/Proyectos/lyn LYN_PULSO_TUI=dump /datos/Proyectos/lyn/target/debug/lyn /datos/Proyectos/pulso/pulso.lyn
```

## Controls

- `1` `2` `3` : jump to Outputs, Inputs, or Streams
- Arrows : change row and move volume
- `M` : mute
- `D` : default device
- `O` : show or hide monitor sources
- `R` : reload
- `Q` : quit

## Backend

Device reads and writes use `pactl`. The spectrum comes from `pw-cat` on the output monitor. Those are foreign programs: kit **TAINTED** until `verify_gate`. The logic and every character are in `pulso.lyn`.
