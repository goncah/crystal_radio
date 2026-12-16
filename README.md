<h1 align="center">Crystal Radio</h1>

<p align="center">
  A 3D-printed AM radio with <b>no battery</b>. It runs on the energy of the radio waves themselves.<br>
  Even the <b>tuning capacitor</b>, the <b>earphone</b> and the <b>screws</b> are printed.
</p>

<p align="center"><img src="docs/images/hero.png" width="720" alt="Brown vintage-style radio with a round grille, a brass-coloured tuning knob and a dial from 0 to 10"></p>

<p align="center">
  <a href="guide/crystal_radio_assembly_guide.pdf"><b>Illustrated assembly guide (PDF)</b></a> ·
  <a href="print/crystal_radio_A1_PLA.3mf"><b>Bambu Studio project</b></a> ·
  <a href="print/stl"><b>STL files</b></a> ·
  <a href="crystal_radio.scad"><b>OpenSCAD source</b></a>
</p>

## Highlights

- **No battery, no chips, no metal screws.** Besides the printed parts you need wire, copper and Kapton tape, a diode, a resistor and a piezo disc.
- **Printed variable capacitor.** Two foil-covered discs replace the tuning capacitor that is now hard to buy.
- **Printed earphone** built around a cheap piezo disc.
- **Printed screws, nuts and terminals** with 45° threads that need no supports.
- **Three plates, no supports, about 420 g of PLA.** Sized for a 256 × 256 mm bed.
- **One parametric OpenSCAD file**, with built-in collision checks.

| | |
|---|---|
| Band | Medium wave (AM), about 530–1600 kHz (calculated) |
| Case | 205 × 130 × 75 mm including the feet, plus the knob and rear terminals |
| Coil | 52 turns, about 300 µH, with three taps |
| Capacitor | Roughly 30 pF to 250–400 pF, depending on how flat the foil lies |
| Detector | OA95 germanium diode |
| Aerial and ground | 10–30 m of wire and a real ground connection |

> [!NOTE]
> **Project status:** every part has been sliced without errors and the assembly has been checked for collisions in software. The tuning range is calculated, and reception has not been measured yet. If you build one, please open a [build report](../../issues/new?template=build_report.md) and say what you hear.

## Is there anything to hear where you live?

Check this before you spend money. Many medium-wave transmitters have closed, and a crystal radio only picks up reasonably strong stations. Try any ordinary AM radio at home, by day and after dark. If it only finds faint stations, this one will probably stay silent.

## How it works

<p align="center"><img src="docs/images/circuit.png" width="720" alt="Circuit diagram: aerial coil, tuned coil with variable capacitor, diode, 100 kilohm resistor and earphone"></p>

1. The **aerial** collects signals from every station at once and sends them through the 12-turn coil to ground.
2. The **52-turn coil and the variable capacitor** resonate at one frequency. Turning the knob changes which one.
3. The **diode** passes the signal in one direction only, which recovers the sound from the radio wave.
4. The **piezo earphone** turns that tiny voltage into sound.

The coil stays the same and the capacitor does the tuning: *f* = 1 / (2π√(LC)). With 300 µH, the full capacitor range needed is:

| Frequency | Capacitance needed |
|---|---|
| 530 kHz (dial at 0) | 300 pF |
| 1600 kHz (dial at 10) | 33 pF |

<table>
  <tr>
    <td align="center"><img src="docs/images/stator.png" alt="Stator disc with copper foil under Kapton"></td>
    <td align="center"><img src="docs/images/rotor.png" alt="Rotor disc with copper foil and a hexagonal shaft"></td>
    <td align="center"><img src="docs/images/earphone.png" alt="Exploded earphone: nozzle, spacer ring, piezo disc and cup"></td>
  </tr>
  <tr>
    <td><b>Stator.</b> Fixed half-disc of copper foil, insulated with Kapton.</td>
    <td><b>Rotor.</b> Turns with the knob. The more the foils overlap, the lower the frequency.</td>
    <td><b>Earphone.</b> A 27 mm piezo disc held between a ledge and a spacer ring.</td>
  </tr>
</table>

## Parts to buy

References are from [mauser.pt](https://mauser.pt), a Portuguese shop. Equivalent parts from elsewhere work just as well. Check stock before you order.

| Qty | Part | Ref. | Used for |
|---|---|---|---|
| 1 | Enamelled copper wire 0.2 mm, 888 m (Synflex) | [096-4911](https://mauser.pt/096-4911/fio-bobinagem-0-2mm-888m-synflex-1040-0200-44) | Coil (about 17 m) and aerial |
| 1 | Flexible wire 0.14 mm², red, 10 m | [016-0149](https://mauser.pt/catalog/product_info.php?products_id=016-0149) | Earphone lead, rotor wire |
| 1 | Flexible wire 0.14 mm², black, 10 m | [016-0150](https://mauser.pt/catalog/product_info.php?products_id=016-0150) | Earphone lead, ground lead |
| 1 | Germanium diode OA95 | [007-0513](https://mauser.pt/007-0513/diodo-germanio-oa95) | Detector |
| 1 | Resistor 100 kΩ, 1/4 W | [104-0075](https://mauser.pt/catalog/product_info.php?products_id=104-0075) | Across the earphone |
| 1 | Piezo disc 27 × 0.47 mm, **without** tone generator | [091-0664](https://mauser.pt/091-0664/pastilha-piezo-sem-gerador-de-tons-27x0-47mm-30v-4khz) | Earphone |
| 1 | Copper foil tape, 20 mm wide | [095-6889](https://mauser.pt/095-6889/fita-condutora-de-cobre-adesiva-20mm-20m) | Capacitor plates, terminals |
| 1 | Kapton (polyimide) tape, 20 mm wide | [096-6357](https://mauser.pt/catalog/product_info.php?products_id=096-6357) | Capacitor insulation |

You will also need basic soldering tools, a sharp knife, scissors, a multimeter for the checks, and something to use as a ground.

<details>
<summary><b>Substitutions</b></summary>

- **Diode:** other germanium types such as 1N34A or AA119 should work. A BAT43 Schottky is a cheaper fallback, but it is quieter on weak stations. Ordinary silicon diodes such as the 1N4148 are a poor choice here.
- **Coil wire:** thicker wire fits the same printed former with a different number of turns. All three give about 300 µH:

  | Wire | Turns | Start above the flange |
  |---|---|---|
  | 0.2 mm | 52 | 18 mm |
  | 0.3 mm | 56 | 12 mm |
  | 0.4 mm | 60 | 4 mm |

- **Piezo disc:** the rim must be solderable, and the earphone cup is made for a 27 mm disc.

</details>

## Printing

Open [`print/crystal_radio_A1_PLA.3mf`](print/crystal_radio_A1_PLA.3mf) in Bambu Studio. It is set up for a Bambu Lab A1 with a 0.4 mm nozzle, PLA Basic and the textured PEI plate.

| Plate | Contents | Time | Filament |
|---|---|---|---|
| **1. Small parts** | Knob, screws, terminals, earphone, coil former, insulators | 4 h 39 min | 85 g |
| **2. Tub** | The case with its front panel | 5 h 21 min | 223 g |
| **3. Back panel and capacitor** | Back panel, stator, rotor | 4 h 07 min | 112 g |

**Print plate 1 first.** It contains every type of thread, so you can check the fit before committing to the case. It also looks good in a second colour.

<details>
<summary><b>Using another printer or slicer</b></summary>

The [STL files](print/stl) are already in print orientation. Use these settings:

| Parts | Settings |
|---|---|
| Everything | 0.20 mm layers, 3 walls, 5 top and 4 bottom layers, 15 % gyroid, no supports, no brim |
| Knob and earphone parts | 0.16 mm layers |
| Screws, bolts, nuts and washer | 0.16 mm layers, 6 walls, 100 % infill |
| Insulators | 5 walls |
| Stator and rotor | Ironing on top surfaces, so that the foil lies flat |

Quantities: 5 × `thumbscrew`, 5 × `post_bolt`, 5 × `post_nut`, 2 × `insulator` and one of everything else. The largest part, `tub`, needs a bed of at least 205 × 130 mm.

</details>

## Assembly

<p align="center"><img src="docs/images/exploded.png" width="560" alt="Exploded view of the radio with every part labelled"></p>

The [**illustrated PDF guide**](guide/crystal_radio_assembly_guide.pdf) covers every step with labelled pictures. In short:

1. **Test the threads** with a terminal nut and bolt.
2. **Wind the coil:** 52 turns with taps at 20, 30 and 40, then 12 turns with a tap at 6.
3. **Cover the stator** with copper tape, then with Kapton.
4. **Cover the rotor** with copper tape only, and solder a flexible wire to its back.
5. **Fit the capacitor** into the case.
6. **Fit the knob**, then check for shorts (see below).
7. **Mount the coil** behind the grille.
8. **Fit the five terminals** to the back panel.
9. **Wire it up**, as shown here.
10. **Build the earphone** and test it for a click.
11. **Close the case.**
12. **Connect the aerial and ground.**
13. **Tune in**, somewhere quiet.

<p align="center"><img src="docs/images/wiring.png" width="760" alt="Colour-coded wiring between the coil, the capacitor and the rear terminals"></p>

<details>
<summary><b>What the letters on the coil mean</b></summary>

<img src="docs/images/coil.png" width="420" alt="Wound coil with ends A to E labelled">

| Point | What it is | Goes to |
|---|---|---|
| A | Start of the 52-turn coil, at the flange | Rotor |
| B | End of the 52-turn coil | GND and stator |
| C | Start of the 12-turn coil | GND and stator |
| D | End of the 12-turn coil | ANT 1 |
| E | Tap at turn 6 of the 12-turn coil | ANT 2 |
| Taps at 20, 30, 40 | On the 52-turn coil, counted from the flange | Diode (start with 30) |

</details>

**Three things that are easy to get wrong**

- **Check the capacitor before you wire the coil.** Measure between rotor and stator while turning the knob through its full range. It must read open circuit everywhere. Once the coil is connected, this test no longer works.
- **Solder quickly near PLA.** It softens at about 60 °C. It is safer to solder the wire to the copper tape first and then stick the tape down.
- **Keep the foil flat.** Bumps hold the plates apart, and the radio can no longer reach the low end of the band.

## Aerial and ground

The signal current flows from the aerial, through the coil and into the ground, so **the ground matters as much as the aerial**.

- **Aerial:** 10–30 m of wire, outdoors and as high as possible. One strand of 0.2 mm wire is too weak, so twist four together and solder all four at the radio end.
- **Ground:** a metal rod in moist soil, or a metal water pipe that runs into the ground.
- **No ground available?** Connect a second wire of 10–25 m to GND and lay it along the floor or balcony, away from the aerial. It is weaker than a real ground but much better than nothing.
- **ANT 1** is louder. **ANT 2** separates stations better.

> [!WARNING]
> Never connect this radio to a mains socket, the mains earth or a gas pipe. Keep the aerial well away from power lines. Disconnect it, and stay away from it, when thunderstorms are about and whenever you are not listening.

## Tinkering

### Build it yourself

You need [OpenSCAD](https://openscad.org) (tested with 2021.01) and the Liberation Sans font. No libraries are required.

```bash
# Preview: open crystal_radio.scad and press F5. Set EXPLODE to 40 to spread the parts.

# Export one part
openscad -D 'PART="knob"' -o knob.stl crystal_radio.scad

# Rebuild all STLs and the Bambu Studio project (needs Bambu Studio and Python 3)
print/build.sh

# Rebuild the PDF guide from the model (needs Pillow and Google Chrome)
python3 guide/build_guide.py
```

> [!IMPORTANT]
> `print/build.sh` overwrites the `.3mf`, including any changes you saved in Bambu Studio. Keep a copy first.

### Useful parameters

They are all near the top of [`crystal_radio.scad`](crystal_radio.scad).

| Parameter | Default | Change it to |
|---|---|---|
| `TITLE` | `"CRYSTAL RADIO"` | Put your own name on the front and back |
| `THREAD_CLR` | `0.2` | Loosen (0.3) or tighten (0.15) all printed threads |
| `D` | `75` | Make the case deeper, for example `90` for more room inside |
| `L2_TURNS` | `52` | Match the coil you actually wind; rendering fails if it does not fit the former |
| `WIRE` | `0.235` | Wire diameter including enamel, as wound |
| `FILM` | `0.15` | Allow for thicker foil or insulation in the capacitor |

Other dimensions depend on each other. `PIEZO_D`, for example, does not resize the whole earphone, so check the result before you print.

### Check your changes

The model can test itself for collisions. Run it with check numbers 1 to 8:

```bash
openscad -D 'PART="check"' -D SIMPLE_THREADS=true -D CHECK=3 -o check.stl crystal_radio.scad
```

| Check | What it tests | Good result |
|---|---|---|
| 2, 3, 4, 5 | Stator, rotor at five dial positions, coil, knob | "Top level object is empty" |
| 1, 6 | Back panel on the case, bolts in the panel | Only touching faces, with practically no volume |
| 7, 8 | Capacitor stops at each end of the dial | **Not** empty: the stops must block the rotor |

### Adjust the tuning range

| Turns of 0.2 mm wire | Inductance | Effect |
|---|---|---|
| 44 | 224 µH | Moves the whole range up in frequency |
| 48 | 261 µH | |
| **52** | **300 µH** | **Default** |
| 56 | 340 µH | |
| 60 | 382 µH | Moves the whole range down; the most that fits |

### Ideas to try

- Move the diode between the taps: fewer turns towards GND give sharper tuning, more turns usually give more volume.
- Compare different diodes on the same weak station.
- Replace the long wire with a large loop connected between ANT 1 and GND.
- Rub paint or wax crayon into the engraved dial to make it stand out, as in the pictures.
- Note where your stations fall on the dial and engrave your own scale.

## Troubleshooting

| You notice | Try this |
|---|---|
| No sound at all | Test the earphone for a click, then improve the ground |
| The knob changes nothing | Look for a short or a loose wire at the capacitor |
| Very weak sound | Use a longer, higher aerial, or loosen the earphone nozzle slightly |
| Several stations at once | Use ANT 2, or move the diode to the tap at turn 40 |
| The low end is out of reach | Flatten the foils, tighten the knob screw a little, or add turns |
| The high end is out of reach | Remove turns at the flange end, two or three at a time |

## What is in this repository

```
crystal_radio.scad        The whole model, with notes on parts and circuit
docs/images/              Pictures for this page
guide/                    Assembly guide (PDF) and the scripts that build it
print/
├── crystal_radio_A1_PLA.3mf   Bambu Studio project, three plates
├── stl/                       All 15 parts, in print orientation
├── bambu/                     Print profile and helper scripts
└── build.sh                   Rebuilds the STLs and the project
```

## Contributing

Reports from real builds are the most useful contribution. Please include your region, aerial and ground, the stations you heard and their dial positions: the [build report](../../issues/new?template=build_report.md) form asks for all of it. Fixes and remixes are welcome too.

- [Contributing guide](CONTRIBUTING.md)
- [Getting help](SUPPORT.md)
- [Security and safety](SECURITY.md)
- [Code of conduct](CODE_OF_CONDUCT.md)
- [Changelog](CHANGELOG.md)

## Credits

- **[Hugo Gonçalves](https://github.com/goncah)**: idea, requirements, design decisions and part selection.
- **[Claude](https://claude.com/claude-code)** (Claude Opus 5.5 by Anthropic, working in Claude Code): OpenSCAD model, circuit calculations, print setup, scripts, assembly guide and documentation.

The design was made with AI help and checked in software, so treat the calculated values as a starting point and trust your own measurements.

## Licence

- **Design and documentation** (model, STL files, print project, guide, pictures and text): [CC BY-SA 4.0](LICENSE). You may share and adapt them, also commercially, if you give credit and use the same licence.
- **Scripts** in `print/` and `guide/`: [MIT](LICENSE-CODE.md).
