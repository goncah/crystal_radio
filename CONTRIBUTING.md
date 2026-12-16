# Contributing

Thanks for your interest in the radio. You don't need to write code to help: a report from a real build is the most useful contribution of all.

By taking part you agree to follow the [code of conduct](CODE_OF_CONDUCT.md).

## Ways to help

- **Share your build.** Open a [build report](../../issues/new?template=build_report.md), including when it didn't work.
- **Report a problem** with a part, the guide or a script in a [bug report](../../issues/new?template=bug_report.md).
- **Suggest an improvement** in a [feature request](../../issues/new?template=feature_request.md).
- **Send a fix** as a pull request. For anything larger than a small fix, please open an issue first so that nobody works in vain.

## Changing the model

1. Fork the repository and create a branch.
2. Edit `crystal_radio.scad`. Use the parameters at the top where you can, rather than new numbers further down.
3. Run the collision checks. The README explains [how to read the results](README.md#check-your-changes).

   ```bash
   for n in 1 2 3 4 5 6 7 8; do
     echo "== check $n"
     openscad -D 'PART="check"' -D SIMPLE_THREADS=true -D CHECK=$n -o check.stl crystal_radio.scad
   done
   rm -f check.stl
   ```

4. Export every part you changed and slice it. Parts must print **without supports**.
5. Commit the updated STL files together with the model.

### Files that are generated

| File | Made by |
|---|---|
| `print/stl/*.stl`, `print/crystal_radio_A1_PLA.3mf` | `print/build.sh` |
| `guide/crystal_radio_assembly_guide.pdf` | `guide/build_guide.py` |

- `print/build.sh` overwrites the `.3mf`, including settings saved by hand in Bambu Studio. Leave the `.3mf` out of your pull request unless your change needs it.
- `guide/guide.scad` repeats some dimensions from the model. If you change those, update both files.
- The pictures in `docs/images/` are made from the guide. Replace them if your change makes them wrong.

## Pull requests

- Keep each pull request to one subject.
- Say what you printed or tested, and what you didn't.
- Add a line under "Unreleased" in the [changelog](CHANGELOG.md).
- Say so if you used an AI tool for a substantial part, and check its work yourself.

## Licence

Contributions are published under the same terms as the project: [CC BY-SA 4.0](LICENSE) for the design and documentation, [MIT](LICENSE-CODE.md) for the scripts.
