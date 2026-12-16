#!/usr/bin/env python3
"""Resolve a Bambu Studio preset's "inherits" chain into one flat JSON.

The Bambu Studio CLI does not reliably resolve parents of user presets
(it fills missing values with generic defaults, e.g. a 200 x 200 bed),
so every value is written out explicitly.

usage: flatten_preset.py <preset.json> <system profile dir> <out.json>
       (system profile dir: ~/.config/BambuStudio/system/BBL)
"""
import json
import pathlib
import sys

src, sysdir, out = sys.argv[1], pathlib.Path(sys.argv[2]), sys.argv[3]

index = {}
for f in sysdir.glob("*/*.json"):
    try:
        d = json.loads(f.read_text())
    except (ValueError, UnicodeDecodeError):
        continue
    if isinstance(d, dict) and "name" in d:
        index.setdefault((d.get("type"), d["name"]), d)

leaf = json.loads(pathlib.Path(src).read_text())
chain = [leaf]
while chain[-1].get("inherits"):
    key = (leaf["type"], chain[-1]["inherits"])
    if key not in index:
        sys.exit(f"parent preset not found: {key}")
    chain.append(index[key])

flat = {}
for d in reversed(chain):
    flat.update(d)

# Keep the leaf's identity; point at the system preset it derives from.
for k in ("name", "from", "type", "instantiation"):
    if k in leaf:
        flat[k] = leaf[k]
flat["inherits"] = leaf.get("inherits", "")
flat.pop("setting_id", None)
if "compatible_printers" in leaf:
    flat["compatible_printers"] = leaf["compatible_printers"]

pathlib.Path(out).write_text(json.dumps(flat, indent=4) + "\n")
print(f"{out}: {len(chain)} levels, {len(flat)} keys")
