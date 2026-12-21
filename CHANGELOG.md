# Changelog

Notable changes to this project are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- Optional hand-cranked coil winder: it holds the coil former and the wire spool. Five new parts and a fourth plate in the Bambu Studio project.
- Assembly guide: eight illustrated pages on building and using the coil winder (W1 to W8).
- `guide/build_guide.py` now also renders the README pictures in `docs/images`, so they stay in step with the model.
- Parametric OpenSCAD model of the radio: case, coil former, variable capacitor, knob, terminals, screws, earphone and aerial insulators.
- STL files for all 20 parts and a four-plate Bambu Studio project for the A1.
- Illustrated assembly guide (PDF) and the scripts that build it.
- Collision checks built into the model.
- README, licences, and community files for contributors.

### Changed

- Printed threads are looser: `THREAD_CLR` goes from 0.2 to 0.35 mm, because screws took too much force to turn.
- The earphone nozzle has a lead-in chamfer on the end that enters the cup.

### Fixed

- The earphone nozzle did not fit the cup: coarse facets in the 32 mm thread cut up to 0.8 mm into the hole. Print both parts again.

### Known limitations

- The tuning range is calculated. Reception has not been measured yet.
