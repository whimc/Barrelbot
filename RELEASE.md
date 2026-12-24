# Packaging and releasing Barrelbot

The release number is in [VERSION](VERSION). v16 targets Minecraft Java 26.3. Data and resource packs ship together.

## Build locally

From the repository root with Python 3.9 or newer, run the following.

```sh
python3 scripts/package_release.py
python3 scripts/check_packs.py
python3 scripts/check_resources.py
```

The packager reads the two checked-in directories under `build/` and writes `dist/barrelbot_data_pack_v16.zip` and `dist/barrelbot_resource_pack_v16.zip`. Each archive has `pack.mcmeta` and `LICENSE` at the root. Packaging uses fixed ZIP timestamps and requires no Beet installation or private dependencies.

Run [GameTest and the server and client checks](docs/testing.md) on the candidate. Check the install instructions against a fresh world and a copy of an older world.

## Publish a version

1. Update `VERSION` to a positive integer. Match the filenames in the README and add `release-notes/v<N>.md`. Review [licensing and ownership](LICENSING.md) and retain credits.
2. Submit a pull request. The [CI workflow](.github/workflows/checks.yml) validates the packs, runs the gameplay suite and uploads **barrelbot-packs**. A manual [Release workflow](.github/workflows/release.yml) run produces the same artifact without publishing.
3. After review, merge and verify the intended commit on `main`. To publish, create and push a matching tag from that commit.

```sh
tag="v$(cat VERSION)"
git tag -a "$tag" -m "Barrelbot $tag"
git push origin "refs/tags/$tag"
```

A tag push reuses CI. The publish job checks the tag against `VERSION`, downloads the tested artifact and attaches both ZIPs and the corresponding notes to a GitHub release. Check the release page for both downloads. Never move an existing tag to replace a released build.
