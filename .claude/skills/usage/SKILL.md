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
| `launcher.package`, `game.package`, `server.package` | built with the host's Nixpkgs |

The module also turns on `hardware.graphics`, because the graphics driver comes from the host.

## Which Nixpkgs is used

- **Modules and overlay:** the Nixpkgs of the user's configuration, so libraries are shared with the system. No `inputs.nixpkgs.follows` is needed for that.
- **`nix run`, `nix profile` and `packages.*`:** the revision in this repository's `flake.lock`, which CI tests.
- **Fallback:** set the `package` options to the matching `packages.<system>` output to use the locked revision in a module. Nix does not switch over by itself when a build fails.

Never let a module default point to `self.packages`: that brings back a second copy of every library. `tests/module.nix` guards this.

When an option or package changes, update the overlay, this skill and `README.md` together.
