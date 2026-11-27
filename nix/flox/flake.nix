{
  description = "Flox package flake for Devbox";

  nixConfig = {
    extra-substituters = [ "https://cache.flox.dev" ];
    extra-trusted-public-keys = [ "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs=" ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    # Pull Flox directly from their official flake
    flox.url = "github:flox/flox";
  };

  outputs = { self, nixpkgs, flake-utils, flox }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in {
        packages = {
          # We alias the flox default package from their repo to 'flox' here
          flox = flox.packages.${system}.default;
          default = flox.packages.${system}.default;
        };
      }
    );
}
