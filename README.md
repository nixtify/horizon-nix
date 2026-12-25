# horizon-nix

Play [Horizon](https://github.com/horizon-rust/horizon), Minecraft: Java Edition rewritten in Rust, on NixOS.

[Play](#play) · [Host a server](#host-a-server) · [NixOS module](#nixos-module) · [Channels](#channels)

[![CI](https://github.com/nixtify/horizon-nix/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/nixtify/horizon-nix/actions/workflows/ci.yml)

> [!IMPORTANT]
> You need a Microsoft account that owns Minecraft: Java Edition. Neither Horizon nor this flake ships Mojang's files.

## Play

```bash
nix run github:nixtify/horizon-nix
```

This starts the Horizon launcher, which downloads, prepares and updates the game for you. To keep it in your application menu:

```bash
nix profile add github:nixtify/horizon-nix
```

## Host a server

```bash
nix run github:nixtify/horizon-nix#horizon-server
```

The server package runs headless and needs no audio or graphics libraries.

## NixOS module

```nix
# flake.nix
inputs.horizon-nix.url = "github:nixtify/horizon-nix";
```

```nix
# configuration.nix, with inputs passed through specialArgs
{ inputs, ... }:
{
  imports = [ inputs.horizon-nix.nixosModules.default ];

  programs.horizon.enable = true;
}
```

That installs the launcher and enables graphics. The rest is optional:

| Option | Default | What it does |
| --- | :---: | --- |
| `launcher.enable` | `true` | Horizon launcher |
| `game.enable` | `false` | Game and command-line tools without the launcher |
| `server.enable` | `false` | Dedicated server |
| `channel` | `"release"` | `"release"` or `"nightly"`, for game and server |

The module uses the Nixpkgs of your own configuration, so libraries are shared with the rest of your system instead of being installed a second time. `nix run` and `nix profile` use the tested revision from this repository.

If your Nixpkgs ever causes trouble, switch back to the tested build:

```nix
programs.horizon.launcher.package = inputs.horizon-nix.packages.${pkgs.stdenv.hostPlatform.system}.horizon-launcher;
```

`game.package` and `server.package` work the same way.

## Channels

| | Release | Nightly |
| --- | --- | --- |
| Game | `#horizon` | `#horizon-nightly` |
| Server | `#horizon-server` | `#horizon-server-nightly` |

Horizon has shipped its game only as Nightlies since 2026-10-28, so the release channel is frozen. Nightlies disappear upstream after about a week. If a download fails, refresh the flake:

```bash
nix run --refresh github:nixtify/horizon-nix#horizon-nightly
```

## Trust

Hashes are pinned only after Horizon's Ed25519 release signature has been verified. A daily job does this automatically and stops if a signature is missing or wrong.

## Good to know

- `x86_64-linux` only.
- Packaging code is GPL-3.0-only, Horizon itself is MIT. See [NOTICE.md](NOTICE.md).
- Independent project, not affiliated with Horizon, Mojang or Microsoft.
