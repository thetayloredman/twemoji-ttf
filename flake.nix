{
  description = "Twemoji TTF";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    twemoji-src = {
      url = "github:jdecked/twemoji/v17.0.3";
      flake = false;
    };
  };

  outputs =
    { nixpkgs, twemoji-src, ... }:

    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems =
        f:
        nixpkgs.lib.genAttrs systems (
          system:
          let
            pkgs = import nixpkgs { inherit system; };
          in
          f pkgs
        );

    in
    {
      packages = forAllSystems (pkgs: {
        default = pkgs.callPackage ./default.nix { inherit twemoji-src; };
      });
    };
}
