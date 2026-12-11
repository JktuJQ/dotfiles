{
  description = "C development environment";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  };

  outputs =
    {
      self,
      flake-utils,
      nixpkgs,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            gcc
            gdb
            gnumake
            cmake
            valgrind

            clang-tools
          ];
          shellHook = /* bash */ ''
            echo -e "\e[36m\e[0m C (gcc) environment ready"
          '';
        };
      }
    );
}
