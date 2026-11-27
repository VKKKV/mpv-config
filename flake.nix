{
  description = "Kita's mpv configuration";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = {
    self,
    nixpkgs,
  }: let
    systems = ["x86_64-linux" "aarch64-linux"];
    eachSystem = f:
      nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
  in {
    packages = eachSystem (pkgs: {
      default = pkgs.callPackage ./package.nix {};
      mpv-config = pkgs.callPackage ./package.nix {};
    });

    outPath = ./.;

    formatter = eachSystem (pkgs: pkgs.alejandra);
  };
}
