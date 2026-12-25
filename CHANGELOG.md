# Changelog

Notable changes to this project are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

## [0.0.1] - 2026-12-25

First release. The radio has been printed, assembled and soldered, and it works.

### Added

- Optional hand-cranked coil winder: it holds the coil former and the wire spool. Eight new parts and a fourth plate in the Bambu Studio project.
- Assembly guide: eight illustrated pages on building and using the coil winder (W1 to W8).
- `guide/build_guide.py` now also renders the README pictures in `docs/images`, so they stay in step with the model.
- Parametric OpenSCAD model of the radio: case, coil former, variable capacitor, knob, terminals, screws, earphone and aerial insulators.
- STL files for all 23 parts and a four-plate Bambu Studio project for the A1.
- Illustrated assembly guide (PDF) and the scripts that build it.
- Collision checks built into the model.
- README, licences, and community files for contributors.

### Changed

- Printed threads are looser: `THREAD_CLR` goes from 0.2 to 0.35 mm, because screws took too much force to turn.
- The earphone nozzle has a lead-in chamfer on the end that enters the cup.

### Fixed

- The coil winder arbor came off the bed mid-print: it was a 150 mm tower standing on its 14 mm hex end. It is now two parts, the shaft and the chuck, each printed standing on a 76 mm face and joined by a stud with a left-hand thread, so that winding tightens it. Print `winder_arbor`, `winder_chuck` and `winder_stud`.
- The coil winder handle stood on almost nothing (about 8 mm² of the first layer touched the bed) and could come loose. It now prints flat end down.
- The spool post was a 12 mm column 125 mm tall on top of the winder base: it swayed, strung to the bearing pedestals and would break across its layers. It is now a separate part, `winder_post`, printed lying on a flat and pushed into a socket in the base.
- The crank screw hole in the arbor had a left-hand thread, because it was cut with a mirror: the thumbscrew could not go in.
- The earphone nozzle did not fit the cup: coarse facets in the 32 mm thread cut up to 0.8 mm into the hole. Print both parts again.

### Known limitations

- The tuning range is calculated and has not been measured yet.
