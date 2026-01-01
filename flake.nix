{
  description = "Wrapper around topiary that provides a formatter for Nim";

  # I don't want to rebuild everything
  nixConfig = {
    extra-substituters = [
      "https://tweag-topiary.cachix.org"
    ];
    extra-trusted-public-keys = [
      "tweag-topiary.cachix.org-1:8TKqya43LAfj4qNHnljLpuBnxAY/YwEBfzo3kzXxNY0="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    topiary.url = "github:tweag/topiary";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      topiary,
      ...
    }@inputs:

    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        src = ./.;
        topiaryPkg = topiary.packages.${system}.default;
        bin = pkgs.lib.getExe topiaryPkg;
        wrapperScript = pkgs.writeScript "topiary-nim" ''
          #!/bin/bash
          export TOPIARY_LANGUAGE_DIR=${src}/languages
          export TOPIARY_CONFIG_FILE=${src}/config.ncl

          # If input is getting piped in, then we need to specify the language since it can't tell
          # without an extension
          if [[ -t 0 ]]; then
            ${bin} format $@
          else
            ${bin} format --language nim $@
          fi
        '';
      in
      {
        packages.default = pkgs.stdenv.mkDerivation {
          pname = "topiary-nim";
          version = "0.1.0";

          src = src;

          installPhase = ''
            mkdir -p $out/bin
            cp ${wrapperScript} $out/bin/topiary-nim
          '';

          checkInputs = [
            topiaryPkg
            pkgs.delta
          ];
          doCheck = false;
          checkPhase = ''
            sh test.sh
          '';
        };

        devShells.default = pkgs.mkShell {
          packages = [ topiaryPkg ];
          shellHook = ''
            export TOPIARY_LANGUAGE_DIR=$(pwd)/languages
            export TOPIARY_CONFIG_FILE=$(pwd)/config.ncl
          '';
          TOPIARY_LANGUAGE_DIR = toString ./languages;
          TOPIARY_CONFIG_FILE = toString ./config.ncl;
        };
      }
    );
}
