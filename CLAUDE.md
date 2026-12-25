# horizon-nix

Nix flake that packages the official Horizon binaries (launcher, game, server) for `x86_64-linux`. Nothing is built from source.

## Skills (mandatory)

Before you start a task, match it against this table and load every skill that applies, without being asked. If the topic changes, load the matching skill then.

| Topic | Skill |
| --- | --- |
| Installation, packages, channels, NixOS module, overlay, README | `usage` |
| New versions, `releases.json`, signatures, update workflows | `update-release` |
| `nix/*.nix`, launcher FHS environment, wrappers, libraries, runtime errors | `packaging` |
| Any file change, before committing, and any CI failure | `validate` |

## Layout

- `flake.nix`: outputs, overlay, NixOS module
- `nix/`: launcher, game, server and shared helpers
- `releases.json`: tags and hashes, written only by `scripts/update.py`
- `tests/`: updater tests and package builds from fake archives

## Rules

- Write everything in this repository in English: code, comments, docs, commit messages.
- Never commit secrets, personal data, private host names or local paths.
- Never bypass signature or hash verification.
- Keep this file short. Put commands and longer explanations into a skill, and add new skills to the table.
