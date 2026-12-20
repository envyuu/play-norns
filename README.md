# play-norns: Polyend Play as grid and knobs for norns

A [norns](https://monome.org/docs/norns/) mod that turns a **Polyend Play** into a grid and a knob panel for **every** norns script. No per-script setup.

- The 128 pads are a **grid** (16 × 8) in any grid script.
- The **15 knobs** control the running script's parameters, with names, values and bars on the Play's display.
- The encoder, the buttons below the display and the side columns are the norns encoders and keys, plus pages.

![A Polyend Play next to a norns running bloom: the pads are the grid, the display shows the script's parameters](doc/play-norns.jpg)

## What you need

- A norns or norns shield.
- A Polyend Play with the custom firmware **[play-envyu](https://github.com/envyuu/play-envyu) 0.3 or later**, which adds *Norns Mode*.
- A USB data cable between the two.

Unofficial, not affiliated with Polyend or monome.

## Install

### 1. Copy the mod to the norns

**With internet on the norns (recommended):** open [maiden](https://monome.org/docs/norns/maiden/) in a browser on the same network (`http://norns.local`) and type this into the command line at the bottom:

```
;install https://github.com/envyuu/play-norns
```

**Without internet:**

1. On this page, choose **Code > Download ZIP** and unpack it. Rename the folder from `play-norns-main` to `play-norns`, because the folder name becomes the mod name.
2. Connect your computer to the norns hotspot, or to the same Wi-Fi as the norns.
3. In a terminal (macOS or Linux), go to the folder and run `bash install_offline.sh`. The default password is `sleep`; nothing appears while you type it.

### 2. Turn it on

On the norns itself (tap **K1** if a script is on the screen, then go to SYSTEM):

![Four norns screens: open SYSTEM > MODS, turn E3 until + appears next to PLAY-NORNS, restart, then a dot marks the loaded mod](doc/norns-steps.png)

If **midigrid** is installed, turn it off in the same list (E3 counterclockwise) before you restart. Both mods take over the grid, so never run them together.

### 3. Connect and play

1. Connect the Play to the norns by USB.
2. On the Play, press the **encoder** to open the menu. Press the **lower button left of the display** until the **envyu** tab is selected, then open **Norns Mode**.
3. Start any script on the norns. Its parameters appear on the Play's display and the pads become its grid.

To leave Norns Mode, press the encoder again.

### Update

In maiden, open the project manager, find **play-norns** and update it. Without internet, run `install_offline.sh` again from the new download. Then SYSTEM > RESTART.

## Controls

![The Play from above with eight numbered areas, explained in the table below](doc/controls.jpg)

| | Play | norns |
|---|---|---|
| 1 | Pads 16 × 8 | Grid 128 |
| 2 | 15 knobs (3 rows × 5, as on the display) | Parameters of the current page. Touching a knob highlights its field |
| 3 | Side columns 17 / 18 / 19 | Pages 1–8 / 9–16 / 17–24. Existing pages glow, the current one is bright |
| 4 | Buttons left of the display: upper / lower | Previous / next page |
| 5 | Encoder | **E3**. Press it to leave Norns Mode |
| 6 | Hold **Fill** / **Patterns** + encoder | **E1** / **E2** |
| 7 | The 3 buttons below the display | **K1 K2 K3** (holds work too) |
| 8 | Hold **Shift** + knob | Fine adjustment |

Page 1 is always the script. Parameter groups get their own pages. The norns' own groups (LEVELS, REVERB, COMPRESSOR, SOFTCUT, CLOCK, TAPE) come last.

## Troubleshooting

- **SYSTEM > MODS > play-norns**, then K3 shows whether the Play is connected and how many pages there are.
- No grid in a script: check that the Play is in Norns Mode and connected to the norns, not to a computer.
- The norns shows *audio engine failed* after the restart: SYSTEM > RESTART once more.
- The mod stopped working after a power cut: the files may be empty, install it again. After copying files, always use SYSTEM > RESTART instead of pulling the power.
- In maiden, to see what happened:

```lua
m = require 'core/mods'; print("enabled:", m.is_enabled("play-norns"), "loaded:", m.is_loaded("play-norns"))
for i, d in pairs(midi.devices) do print("midi", i, d.name) end
```

## Development

`luajit test/test_play_mod.lua` runs the mod against mocks of params, MIDI, the mod system and clock, without a norns.

## License

MIT, see [LICENSE](LICENSE).
