{
  nixConfig = {
    extra-substituters = [
      "https://nix-community.cachix.org"
      "https://noctalia.cachix.org"
    ];

    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    import-tree.url = "github:vic/import-tree";
    preservation.url = "github:nix-community/preservation";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia/legacy-v4";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    probe-rs-rules.url = "github:jneem/probe-rs-rules";
    opencode = {
      url = "github:noblepayne/opencode-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    let
      mkHost =
        host:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs host; };
          modules = [
            (inputs.import-tree ./core)
            (inputs.import-tree ./host/${host})
          ];
        };
    in
    {
      nixosConfigurations = {
        desktop = mkHost "desktop";
        hy001 = mkHost "hy001";
      };

      homeConfigurations.nvim = inputs.home-manager.lib.homeManagerConfiguration {
        extraSpecialArgs = { inherit inputs; };

        pkgs = import inputs.nixpkgs {
          system = "x86_64-linux";
        };

        modules = [
          (inputs.import-tree ./core.home)
          (inputs.import-tree ./host.home/nvim)
        ];
      };
    };
}
