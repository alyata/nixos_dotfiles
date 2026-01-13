{
  description = "alyta's NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      # make sure we use a home-manager that uses the same nixpkgs 
      # version as this file
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs: {

    # Changes to the OS itself are specified here
    nixosConfigurations.elephant = nixpkgs.lib.nixosSystem {
      # Pass the input so it can be referenced in the configuration.nix file
      specialArgs = { inherit inputs; }; 
      # Main nixos configuration file
      modules = [./nixos/configuration.nix];
    };

    # Configuration for homeManager, which manages dotfiles for 
    # installed packages
    homeConfigurations = {
      "alyta" = home-manager.lib.homeManagerConfiguration{
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = {inherit inputs;};
        modules = [./home-manager/home.nix];
      };
    };
  };
}
