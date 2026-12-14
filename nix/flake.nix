{
  description = "Bronzo Ball Legendary Nix Flake (wth is a flake?)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    catppuccin = {
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri = {
      url = "github:epireyn/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    tuido = {
      url = "path:/home/pfingsbr/Projects/tuido";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    codex-cli-nix = {
      url = "github:sadjow/codex-cli-nix";
    };
    tas = {
      url = "github:brysenPfingsten/tutor_appointment_filler";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    home-manager,
    ...
  }: let
    commonModules = [
      {
        nixpkgs.config.allowUnfree = true;
        nixpkgs.overlays = [inputs.nur.overlays.default inputs.niri.overlays.niri];
      }
      home-manager.nixosModules.home-manager
    ];

    mkHome = homeFile: {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.extraSpecialArgs = {inherit inputs;};
      home-manager.sharedModules = [
        inputs.spicetify-nix.homeManagerModules.spicetify
        inputs.catppuccin.homeModules.catppuccin
        inputs.niri.homeModules.niri
        inputs.tuido.homeManagerModules.default
        inputs.tas.homeManagerModules.default
      ];
      home-manager.users.pfingsbr = {...}: {
        imports = [homeFile];
      };
    };
  in {
    nixosConfigurations.thinkpad = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules =
        commonModules
        ++ [
          ./hosts/thinkpad/configuration.nix
          (mkHome ./hosts/thinkpad/home.nix)
        ];
    };

    nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules =
        commonModules
        ++ [
          ./hosts/desktop/configuration.nix
          (mkHome ./hosts/desktop/home.nix)
        ];
    };
  };
}
