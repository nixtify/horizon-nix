---
name: packaging
description: How the Horizon binaries run under Nix. Use when changing nix/*.nix or debugging the launcher FHS environment, wrappers, libraries, graphics, audio or the desktop entry.
---

# Packaging

## Launcher (`nix/launcher.nix`)

- Runs in `buildFHSEnv`, because it downloads standard Linux binaries that need `/lib64` and the usual library paths.
- `HORIZON_LAUNCHER_NO_SELF_UPDATE=1`: the launcher is updated through this flake. It still manages the game in `~/.local/share/horizon`.
- `HORIZON_LAUNCHER_DESKTOP_EXEC=horizon-launcher`: menu entries must start the wrapper, not the raw binary.
- `PKG_CONFIG_PATH` is set by hand, because `buildFHSEnv` exports only `/usr/lib/pkgconfig`. The launcher's native build needs it to find ALSA and libudev.
- `SSL_CERT_FILE` is searched at start, because the host's `/etc` is visible inside the environment and distributions name the bundle differently.
- A graphics driver under `/run/opengl-driver` is required. Without one the launcher stops with "Failed to create surface".

## Game and server (`nix/game.nix`, `nix/server.nix`)

- Patched with `autoPatchelfHook`.
- The game loads graphics and windowing libraries at run time through the wrapper's `LD_LIBRARY_PATH`. The driver comes from `/run/opengl-driver`.

## Shared helpers (`nix/lib.nix`)

- Library sets, `fetchAsset` and pin checks.
- A channel with empty hashes evaluates to a placeholder that fails with an explanation when built.

If upstream changes an archive layout, update the install phase and `tests/install_layout_test.py` together.
