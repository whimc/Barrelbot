# Working in Barrelbot

Read [the README](readme.md), [the guide](docs/guide.md), [contribution guidance](CONTRIBUTING.md) and any instructions inside the directory you change. Preserve user edits, existing notices, licenses and authorship. Use synthetic fixtures. Keep credentials, learner identities, private worlds and logs out of commits and pull requests.

## Source of truth

- Edit `build/barrelbot_data_pack/data/` and `build/barrelbot_resource_pack/assets/` directly. Both directories are tracked. Minecraft Java 26.3 uses exact pack formats 121.0 and 97.1 respectively.
- `src/`, Beet, Bolt and KMC configuration preserve the original authoring project. The old 1.21.11 conversion scripts and Beet target ignored `legacy-build/`. Never use them to regenerate the release packs.
- Runtime entry points are the Minecraft load and tick tags. The puzzle manager discovers bots, functions and Instructors by bounds. Keep per-instance puzzle IDs distinct from shared puzzle type IDs. Preserve original slots, counts, item bindings and unrelated inventory during resets and returns.
- Check the command context before changing a macro. `as` changes the executor, `at` changes position and rotation. Read and write block stacks with `Items`, `Slot`, `count` and `components`. A `minecraft:container` component wraps each stack in a separate slot/item entry.
- Keep model IDs consistent across item commands, wand pages, dispatch tables, atlases, models and textures. Preserve the original overrides recorded in `scripts/legacy_models.json`. Changing that baseline to make a test pass hides a compatibility break.

## Before submitting

1. Exercise the change with a small example and add a regression to `tests/gameplay.py` or `tests/player.py` when appropriate. Use a throwaway world.
2. Run `python3 scripts/package_release.py`, `python3 scripts/check_packs.py` and `python3 scripts/check_resources.py`. Run GameTest on the packaged ZIP with Java 25. Follow [testing](docs/testing.md) for the connected-player and real client checks.
3. Include the exact versions, results, untested paths and migration effects in the pull request. Update player instructions when behavior changes. Keep release tags and distribution separate from routine changes.

Work on a branch. Keep the required GitHub Actions job named **Pack checks** in sync with the protection on `main`. Admins can bypass the rule. Use the ordinary review path for changes.
