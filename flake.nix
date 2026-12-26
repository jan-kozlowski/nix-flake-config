{
  description = "NixOS flake configuration";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    hyprfm.url = "github:soyeb-jim285/hyprfm";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      host =
        hostName: extraModules:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs hostName; };
          modules = [
            ./hosts/${hostName}
            ./modules/configuration.nix
            ./modules/desktop.nix
            ./modules/packages.nix
          ]
          ++ extraModules;
        };
    in
    {
      nixosConfigurations = {
        pc = host "pc" [
          ./modules/nvidia.nix
          ./modules/gaming.nix
        ];
        laptop = host "laptop" [ ];
      };
    };
}
