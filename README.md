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
> **Project status:** the radio has been printed, assembled and soldered, and it works. The tuning range is calculated and has not been measured yet. If you build one, please open a [build report](../../issues/new?template=build_report.md) and say what you hear.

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
| **1. Small parts** | Knob, screws, terminals, earphone, coil former, insulators | 4 h 17 min | 85 g |
| **2. Tub** | The case with its front panel | 5 h 03 min | 223 g |
| **3. Back panel and capacitor** | Back panel, stator, rotor | 3 h 59 min | 112 g |
| **4. Coil winder** (optional) | A hand-cranked jig for winding the coil; see [Winding the coil](#winding-the-coil) | 5 h 55 min | 174 g |

**Print plate 1 first.** It contains every type of thread, so you can check the fit before committing to the case. It also looks good in a second colour.

<details>
<summary><b>Using another printer or slicer</b></summary>

The [STL files](print/stl) are already in print orientation. Use these settings:

| Parts | Settings |
|---|---|
| Everything | 0.20 mm layers, 3 walls, 5 top and 4 bottom layers, 15 % gyroid, no supports, no brim |
| Knob and earphone parts | 0.16 mm layers |
| Winder arbor, chuck and handle | 0.16 mm layers |
| Screws, bolts, nuts and washer, winder stud | 0.16 mm layers, 6 walls, 100 % infill |
| Winder stud | Also a 5 mm brim: it stands on its thread |
| Insulators | 5 walls |
| Stator and rotor | Ironing on top surfaces, so that the foil lies flat |

Quantities: 5 × `thumbscrew`, 5 × `post_bolt`, 5 × `post_nut`, 2 × `insulator` and one of everything else. The optional coil winder (`winder_*`) needs one more `thumbscrew` and two more `post_nut`. The largest part, `tub`, needs a bed of at least 205 × 130 mm.

</details>

## Assembly

<p align="center"><img src="docs/images/exploded.png" width="560" alt="Exploded view of the radio with every part labelled"></p>

The [**illustrated PDF guide**](guide/crystal_radio_assembly_guide.pdf) covers every step with labelled pictures. In short:

1. **Test the threads** with a terminal nut and bolt.
2. **Wind the coil:** 52 turns with taps at 20, 30 and 40, then 12 turns with a tap at 6. The optional [winder](#winding-the-coil) makes this easier.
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

### Winding the coil

The optional winder on plate 4 holds the coil former on a hand crank and the wire spool on a post. You turn the crank with your right hand and guide the wire with your left. **One turn of the crank is one turn of wire.** The [PDF guide](guide/crystal_radio_assembly_guide.pdf) has a page for each step (W1 to W8).

<p align="center"><img src="docs/images/winder.png" width="720" alt="Coil winder: a spool on a post on the left, the coil former on a cranked arbor on the right, the wire running through a guide between them"></p>

You also need two wood screws or a clamp, a candle for the bearings and some Kapton tape.

1. **Print and check the parts.** Plate 4 has the base and its spool post, the arbor in two parts (the shaft and the chuck, which carries the disc and the tie rod) with a stud to join them, the crank, handle and top cone, plus one thumbscrew and two terminal nuts. Push the spool post into the socket in the base's cone, flat side matching the socket. Push the shaft through each bearing on its own: it must turn freely. If it is tight, rub candle wax on it. Then screw the stud into the wide end of the shaft and the chuck onto the stud until the faces meet, firmly by hand. **The stud has a left-hand thread: it screws in anticlockwise.** Winding tightens it.
2. **Fix the base** to the edge of a sturdy table with the bearings towards you, so that the crank hangs past the edge. Use two screws through the holes by the bearings, or a clamp across the strip between them. Sitting at the bearings, the spool post is on your left.
3. **Fit the arbor and the crank.** Push the arbor through both bearings from the far side, hex end first. Slide the crank onto the hex with its pin towards you and fix it with the thumbscrew. Put the handle over the pin and screw a terminal nut onto the tip: the handle must spin freely.
4. **Mount the coil former.** Slide it onto the arbor, open end first, so that the flange points away from the crank. Line its anchor holes up with the index mark in the rim of the disc, press it onto the short spigot and tighten a terminal nut against the hub by hand. A gap in the spigot keeps the wire inside the former from being pinched.
5. **Load the spool.** Drop it onto the post, where the bottom cone centres it, and put the loose top cone over the post, point down. Its weight gives a little drag. If the spool runs on after you stop, put a coin or a nut on the cone.
6. **Thread the wire.** Pull off 30 cm, drop it into the slot of the wire guide and take it under the former. Make the start of the coil (end A) in the holes nearest the flange, and hold it 18 mm above the flange with Kapton.
7. **Wind.** Turn the crank anticlockwise, as seen from where you sit, so that the underside of the former moves away from the spool. Count aloud. Hold the wire lightly between finger and thumb and lay each turn against the last. For a tap at turns 20, 30 and 40, stop with the slot of the former on top, twist a 3 cm loop and push it into the slot. Then wind the 12 turns in the same way.
8. **Take the coil off.** Tape the last turn, cut the wire with 20 cm to spare, undo the nut and slide the coil off.

<table>
  <tr>
    <td align="center" width="38%"><img src="docs/images/winder_crank.png" alt="Exploded view: the arbor slides into the two bearings from the far side, the crank, thumbscrew, handle and nut from the near side"></td>
    <td align="center" width="38%"><img src="docs/images/winder_former.png" alt="Exploded view: the coil former slides onto the arbor open end first and a terminal nut holds it"></td>
    <td align="center" width="24%"><img src="docs/images/winder_spool.png" alt="The spool drops onto the post and the top cone goes on point down"></td>
  </tr>
  <tr>
    <td><b>Step 3.</b> Arbor in from the far side, crank on the hex.</td>
    <td><b>Step 4.</b> Former on, open end first, nut on the hub.</td>
    <td><b>Step 5.</b> Spool between two cones.</td>
  </tr>
</table>

> [!TIP]
> Whenever you let go, tape the last turn down first, or the wire springs loose. If the wire breaks, scrape and twist the two ends together, solder them and wind on.

The spool's size was not published, so the holder fits any spool with a bore from 13 mm to about 44 mm and a flange up to 104 mm across. For other spools, change `WD_POST` and `WD_SPOOL_R` in the coil winder section of `crystal_radio.scad`. Checks 11 to 16 test the winder: its moving parts for collisions through a full turn, and the fit of the stud and the spool post.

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

# Rebuild the PDF guide and the pictures in docs/images (needs Pillow and Google Chrome)
python3 guide/build_guide.py
```

> [!IMPORTANT]
> `print/build.sh` overwrites the `.3mf`, including any changes you saved in Bambu Studio. Keep a copy first.

### Useful parameters

They are all near the top of [`crystal_radio.scad`](crystal_radio.scad).

| Parameter | Default | Change it to |
|---|---|---|
| `TITLE` | `"CRYSTAL RADIO"` | Put your own name on the front and back |
| `THREAD_CLR` | `0.35` | Loosen (0.45) or tighten (0.25) all printed threads |
| `D` | `75` | Make the case deeper, for example `90` for more room inside |
| `L2_TURNS` | `52` | Match the coil you actually wind; rendering fails if it does not fit the former |
| `WIRE` | `0.235` | Wire diameter including enamel, as wound |
| `FILM` | `0.15` | Allow for thicker foil or insulation in the capacitor |

Other dimensions depend on each other. `PIEZO_D`, for example, does not resize the whole earphone, so check the result before you print.

### Check your changes

The model can test itself for collisions. Run it with check numbers 1 to 13:

```bash
openscad -D 'PART="check"' -D SIMPLE_THREADS=true -D CHECK=3 -o check.stl crystal_radio.scad
```

| Check | What it tests | Good result |
|---|---|---|
| 2, 3, 4, 5 | Stator, rotor at five dial positions, coil, knob | "Top level object is empty" |
| 11, 12, 13, 14, 16 | Coil winder: turning parts against the base, former on the arbor, crank above the table, stud in the arbor, spool post in the base | "Top level object is empty" |
| 15 | Coil winder: the two parts of the arbor | Only touching faces, with practically no volume |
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
docs/images/              Pictures for this page, made by guide/build_guide.py
guide/                    Assembly guide (PDF), with the coil winder, and the scripts that build it
print/
├── crystal_radio_A1_PLA.3mf   Bambu Studio project, four plates (the fourth is the coil winder)
├── stl/                       All 23 parts (15 for the radio, 8 for the coil winder), in print orientation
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
