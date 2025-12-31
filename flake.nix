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
      in
      {
        packages.default = pkgs.writeScriptBin "topiary-nim" ''
          #!/bin/bash
          export TOPIARY_LANGUAGE_DIR=${src}/languages
          export TOPIARY_CONFIG_FILE=${src}/config.ncl

          # If input is getting piped in, then we need to specify the language since it can't tell
          # without an extension
          if [[ -t 0 ]]; then
            ${topiaryPkg} format $@
          else
            ${topiaryPkg} format --language nim $@
          fi
        '';

        devShells.default = pkgs.mkShell {
          packages = [ topiaryPkg ];
          TOPIARY_LANGUAGE_DIR = toString ./languages;
          TOPIARY_CONFIG_FILE = toString ./config.ncl;
        };
      }
    );
}
