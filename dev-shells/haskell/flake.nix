{
  description = "Haskell development environment";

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

        ghcVersion = "ghc910"; # "ghc92", "ghc94", "ghc96", "ghc810"

        haskellPackages = pkgs.haskell.packages.${ghcVersion};
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            haskellPackages.cabal-install
            haskellPackages.ghc
            haskellPackages.ghcid

            haskellPackages.haskell-language-server
            haskellPackages.hlint
            haskellPackages.fourmolu
          ];
          shellHook = /* bash */ ''
            echo -e "\e[35m\e[0m Haskell (${ghcVersion}) environment ready"
          '';
        };
      }
    );
}
