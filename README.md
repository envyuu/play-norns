# play-norns: Polyend Play as grid and knobs for norns

A [norns](https://monome.org/docs/norns/) mod that turns a **Polyend Play** into a grid and a knob panel for **every** norns script. No per-script setup.

- The 128 pads are a **grid** (16 × 8) in any grid script.
- The **15 knobs** control the running script's parameters, with names, values and bars on the Play's display.
- The encoder, the buttons below the display and the side columns are the norns encoders and keys, plus pages.

It needs the Play to run the custom firmware **[play-envyu](https://github.com/envyuu/play-envyu) 0.3 or later**, which adds *Norns Mode*. Unofficial, not affiliated with Polyend or monome.

## Install

**With internet on the norns:** in [maiden](https://monome.org/docs/norns/maiden/), type

```
;install https://github.com/envyuu/play-norns
```

**Without internet:** download this repository, put your computer in the norns hotspot (or the same Wi-Fi), then run `bash install_offline.sh`. The default password is `sleep`.

Then on the norns:

1. **SYSTEM > MODS > play-norns**: turn E3 to **+**. If **midigrid** is on, turn it to **−**. Never run both, they both take over the grid.
2. **SYSTEM > RESTART**.

After copying new files, always restart with SYSTEM > RESTART instead of pulling the power. If the norns shows *audio engine failed*, restart once more.

## Use

1. Connect the Play to the norns by USB.
2. On the Play: menu → **Norns Mode**.
3. Load any script on the norns. As soon as it runs, the Play shows the parameter page.

| Play | norns |
|---|---|
| Pads 16 × 8 | Grid 128 |
| 15 knobs (3 rows × 5, as on the display) | Parameters of the current page |
| **Shift** + knob | Fine adjustment |
| Touch a knob | Highlights its field |
| Side columns 17 / 18 / 19 | Pages 1–8 / 9–16 / 17–24; existing pages glow, the current one is bright |
| Buttons left of the display: upper / lower | Previous / next page |
| Encoder | **E3** |
| Hold **Fill** + encoder | **E1** |
| Hold **Patterns** + encoder | **E2** |
| The 3 buttons below the display | **K1 K2 K3** (holds work too) |
| **Menu** | Leave Norns Mode |

Page 1 is always the script. Parameter groups get their own pages. The norns' own groups (LEVELS, REVERB, COMPRESSOR, SOFTCUT, CLOCK, TAPE) come last.

## Troubleshooting

- **SYSTEM > MODS > play-norns**, then K3 shows whether the Play is connected and how many pages there are.
- No grid in a script: check that the Play is in Norns Mode and connected to the norns, not to a computer.
- Mod files with size 0 after a power cut: install again.
- In maiden, to see what happened:

```lua
m = require 'core/mods'; print("enabled:", m.is_enabled("play-norns"), "loaded:", m.is_loaded("play-norns"))
for i, d in pairs(midi.devices) do print("midi", i, d.name) end
```

## Development

`luajit test/test_play_mod.lua` runs the mod against mocks of params, MIDI, the mod system and clock, without a norns.

## License

MIT, see [LICENSE](LICENSE).
