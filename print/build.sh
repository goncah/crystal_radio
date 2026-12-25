#!/usr/bin/env bash
# Rebuild print/stl/*.stl and the Bambu Studio project from crystal_radio.scad
#   Plate 1  knob, screws, terminals, earphone, coil former, insulators
#            (print first: it tests the threads; nice in an accent colour)
#   Plate 2  tub
#   Plate 3  back panel, stator, rotor
#   Plate 4  coil winding jig (optional; with its own nuts and screw)
# Needs openscad, python3 and Bambu Studio (flatpak, started once).
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
scad="$here/../crystal_radio.scad"
sysdir="${BBL_SYSTEM_DIR:-}"
for d in "$HOME/.config/BambuStudio/system/BBL" \
         "$HOME/.var/app/com.bambulab.BambuStudio/config/BambuStudio/system/BBL"; do
    [ -z "$sysdir" ] && [ -d "$d" ] && sysdir="$d"
done
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
if command -v bambu-studio >/dev/null; then bambu=(bambu-studio)
else bambu=(flatpak run --filesystem="$here" --filesystem="$work" com.bambulab.BambuStudio); fi

echo "== STL export"
stl="$here/stl"; mkdir -p "$stl"
pids=()
for p in tub back_panel coil_former stator rotor washer knob knob_screw thumbscrew \
         post_bolt post_nut ear_cup ear_ring ear_nozzle insulator \
         winder_base winder_post winder_arbor winder_chuck winder_stud winder_crank winder_handle winder_cone; do
    openscad -q -o "$stl/$p.stl" -D "PART=\"$p\"" "$scad" & pids+=($!)
done
for i in "${pids[@]}"; do wait "$i"; done

echo "== Presets"
flat() { python3 "$here/bambu/flatten_preset.py" "$1" "$sysdir" "$2"; }
flat "$sysdir/machine/Bambu Lab A1 0.4 nozzle.json" "$work/machine.json"
flat "$here/bambu/process.json" "$work/process.json"
flat "$sysdir/filament/Bambu PLA Basic @BBL A1.json" "$work/pla.json"

echo "== Project"
python3 - "$stl" > "$work/plates.json" <<'PY'
import json, sys
stl = sys.argv[1]
def o(name, n=1, f=1, **kw):
    d = {"path": f"{stl}/{name}.stl", "count": n, "filaments": [f]}
    if kw: d["print_params"] = kw
    return d
def plate(name, *objs):
    return {"plate_name": name, "need_arrange": True,
            "plate_params": {"curr_bed_type": "Textured PEI Plate"}, "objects": list(objs)}
fine = {"layer_height": "0.16"}                 # threads and knob
solid = {**fine, "wall_loops": "6", "sparse_infill_density": "100%",
         "sparse_infill_pattern": "zig-zag"}    # screws
foil = {"ironing_type": "top"}                  # flat under the foil
json.dump({"plates": [
    plate("1 Small parts - print first",
          o("knob", **fine), o("knob_screw", **solid), o("washer", **solid),
          o("thumbscrew", 5, **solid), o("post_bolt", 5, **solid),
          o("post_nut", 5, **solid),
          o("ear_cup", **fine), o("ear_ring", **fine), o("ear_nozzle", **fine),
          o("coil_former"), o("insulator", 2, wall_loops="5")),
    plate("2 Tub", o("tub")),
    plate("3 Back panel and capacitor", o("back_panel"), o("stator", **foil), o("rotor", **foil)),
    plate("4 Coil winder (optional)", o("winder_base"), o("winder_post"), o("winder_arbor", **fine),
          o("winder_chuck", **fine), o("winder_stud", **solid, brim_type="outer_only", brim_width="5"), o("winder_crank"),
          o("winder_handle", **fine), o("winder_cone"),
          o("thumbscrew", **solid), o("post_nut", 2, **solid)),
]}, sys.stdout)
PY
(cd "$work" && "${bambu[@]}" \
    --load-settings "$work/machine.json;$work/process.json" \
    --load-filaments "$work/pla.json" \
    --load-assemble-list "$work/plates.json" \
    --arrange 1 --export-3mf "$work/project.3mf")
python3 "$here/bambu/finish_project.py" "$work/project.3mf" "$here/bambu/process.json" \
    "#6F5034" "$here/crystal_radio_A1_PLA.3mf"
