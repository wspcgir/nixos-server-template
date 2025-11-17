{
  description = "DigitalOcean NixOS image via nixos-generators";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";

    nixos-generators.url = "github:nix-community/nixos-generators";
  };

  outputs = { self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      config = {
        imports = [ "${nixpkgs}/nixos/modules/virtualisation/digital-ocean-image.nix" ];
        system.stateVersion = "25.05";
      };
    in {
      image = (pkgs.nixos config).digitalOceanImage;
    };
}

