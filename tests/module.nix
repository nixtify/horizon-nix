# Evaluation-only check: the NixOS module builds with the Nixpkgs of the host, and the `package`
# options restore the packages built with the locked Nixpkgs.
{
  pkgs,
  self,
  nixosSystem,
}:

let
  inherit (pkgs) lib;
  system = "x86_64-linux";
  locked = self.packages.${system};

  # A host whose Nixpkgs differs from the one locked by this flake.
  installed =
    settings:
    let
      host = nixosSystem {
        modules = [
          self.nixosModules.default
          {
            nixpkgs.hostPlatform = system;
            nixpkgs.overlays = [
              (_final: prev: {
                makeWrapper = prev.makeWrapper.overrideAttrs { horizon_nix_test = "host"; };
                xdg-utils = prev.xdg-utils.overrideAttrs { horizon_nix_test = "host"; };
              })
            ];
            boot.isContainer = true;
            system.stateVersion = "26.05";
            programs.horizon = { enable = true; } // settings;
          }
        ];
      };
    in
    map (package: package.drvPath) host.config.environment.systemPackages;

  everything = {
    channel = "nightly";
    game.enable = true;
    server.enable = true;
  };
  names = [
    "horizon-launcher"
    "horizon-nightly"
    "horizon-server-nightly"
  ];

  host = installed everything;
  pinned = installed (
    lib.recursiveUpdate everything {
      launcher.package = locked.horizon-launcher;
      game.package = locked.horizon-nightly;
      server.package = locked.horizon-server-nightly;
    }
  );
in
assert lib.assertMsg (lib.all (
  name: !lib.elem locked.${name}.drvPath host
) names) "the module does not build with the Nixpkgs of the host";
assert lib.assertMsg (lib.all (
  name: lib.elem locked.${name}.drvPath pinned
) names) "the package options do not restore the locked packages";
pkgs.runCommand "horizon-nix-module" { } "touch $out"
