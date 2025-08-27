{ inputs, ... }:

{
  perSystem = { config, self', pkgs, lib, ... }:
    let
      rpkgs = import inputs.nixpkgs {
        inherit (pkgs) system;
        overlays = with inputs; [
          rust-overlay.overlays.default
        ];
      };
    in
    {
      devShells.default = rpkgs.mkShell rec {
        inputsFrom = [
          config.pre-commit.devShell # See ./nix/pre-commit.nix
        ];

        packages = with rpkgs; [
          bacon
          just
          openssl
          virtualglLib
          vulkan-tools
        ];

        nativeBuildInputs = with rpkgs; [
          pkg-config
        ];

        buildInputs = with rpkgs; [
          alsa-lib-with-plugins.dev
          expat
          libdrm
          libGL
          llvmPackages_15.libllvm
          udev.dev
          xorg.libX11
          xorg.libxcb
          xorg.libXcursor
          xorg.libXi
          xorg.libXrandr
          xorg.libxshmfence
          vulkan-loader
          vulkan-headers
          vulkan-validation-layers
          zlib
          zstd
          (rust-bin.stable."1.88.0".default.override {
            extensions = [ "rust-src" "rust-analyzer" ];
          })
        ];

        LD_LIBRARY_PATH = lib.makeLibraryPath buildInputs;

        shellHook = ''
          echo "Creating symlink for libLLVM-15.so.1; escalating to root..."
          sudo ln -sf ${lib.getLib rpkgs.libllvm}/lib/libLLVM-15.so ${lib.getLib rpkgs.libllvm}/lib/libLLVM-15.so.1
        '';
      };
    };
}
