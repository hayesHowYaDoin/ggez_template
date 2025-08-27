{
  description = ''
    A baseline template for ggez projects.
  '';

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
    flake-root.url = "github:srid/flake-root";
    systems.url = "github:nix-systems/default";
    rust-overlay.url = "github:oxalica/rust-overlay";
    nixgl.url = "github:nix-community/nixGL";
    process-compose-flake.url = "github:Platonic-Systems/process-compose-flake";
    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      flake = false;
    };
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import inputs.systems;

      # See ./nix/modules/*.nix for the modules that are imported here.
      imports = [
        inputs.flake-root.flakeModule
      ] ++ (with builtins;
        map
          (fn: ./nix/${fn})
          (attrNames (readDir ./nix)));
    };
}
