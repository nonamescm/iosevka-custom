{
  description = "Custom Iosevka Fonts";
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.stdenv.mkDerivation {
        name = "iosevka-nonamescm-custom";
        version = "0.1.0";
        src = self;
        installPhase = ''
          mkdir -p $out/share/fonts
          cp -r fonts/* $out/share/fonts/
        '';
      };
    };
}
