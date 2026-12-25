# Pulse

Terminal audio mixer, written in Lyn.

Pulse shows outputs, inputs, and streams in one white mixer. The spectrum follows the current output. Volume moves with a fader on each row.

This is not a 1:1 clone of CAVA, PulseMixer, or btop.

## Run

Lyn programs start with `lyn archivo.lyn`. A `.sh` file is not the start path.

The installed `~/.local/bin/lyn` can lag the checkout. Pulse needs the Lyn that has the TUI library:

```bash
LYN_ROOT=/datos/Proyectos/lyn /datos/Proyectos/lyn/target/debug/lyn /datos/Proyectos/pulso/pulse.lyn
```

Headless dump of the same screen:

```bash
LYN_ROOT=/datos/Proyectos/lyn LYN_PULSE_TUI=dump /datos/Proyectos/lyn/target/debug/lyn /datos/Proyectos/pulso/pulse.lyn
```

## Map

```mermaid
flowchart TD
  start["lyn pulse.lyn"] --> pulse["pulse.lyn"]
  pulse --> tui["std/tui.lyn"]
  pulse --> keys["keys and resize"]
  pulse --> link["std/link.lyn"]
  link --> sock["Pulse native socket"]
  sock --> devices["sinks, sources, streams"]
  sock --> spectrum["output spectrum"]
  tui --> screen["white mixer"]
  devices --> screen
  spectrum --> screen
```

## Controls

| Key | Action |
|---|---|
| `1` `2` `3` | Jump to Outputs, Inputs, or Streams |
| Arrows | Change row, move volume |
| `M` | Mute |
| `D` | Make default device |
| `O` | Show or hide monitor sources |
| `R` | Reload |
| `Q` | Quit |

## Screen

- White theme, dark text
- Tabs for Outputs, Inputs, and Streams
- Spectrum of the current output
- One row per device: name, mute, fader, percent
- Status line with the keys

## Backend

The mixer logic is in `pulse.lyn`. Device reads and writes, and the output spectrum, speak the Pulse native protocol through Lyn sockets. The socket and cookie stay on this machine. The cookie is never printed.
