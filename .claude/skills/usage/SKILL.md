---
name: usage
description: How users consume horizon-nix. Use for any question or change about installation, packages, release and nightly channels, the NixOS module, the overlay or the README.
---

# Usage

## Packages

| Package | Source |
| --- | --- |
| `horizon-launcher` (default) | newest `launcher@X.Y.Z` release |
| `horizon`, `horizon-server` | newest numbered game release `vX.Y.Z` |
| `horizon-nightly`, `horizon-server-nightly` | newest dated Nightly `nightly-YYYY-MM-DD` |

- `horizon` contains `horizon-client`, `horizon-ctl`, `horizon-prepare` and `horizon-server`.
- The server packages need neither ALSA nor udev.
- Horizon has published only Nightlies for the game since 2026-10-28, so the `release` channel is frozen.
- The launcher has no Nightly channel.
- Dated Nightlies stay on GitHub for about a week. An old checkout cannot download an expired one.

## Module options (`programs.horizon`)

| Option | Default |
| --- | --- |
| `enable` | `false` |
| `channel` (`release` or `nightly`; game and server only) | `release` |
| `launcher.enable` | `true` |
| `game.enable` | `false` |
| `server.enable` | `false` |

The module also turns on `hardware.graphics`, because the graphics driver comes from the host.

When an option or package changes, update the overlay, this skill and `README.md` together.
