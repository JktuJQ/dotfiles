{
  description = "Python development environment";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs =
    {
      flake-utils,
      nixpkgs,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

      in
      {
        devShells.default = pkgs.mkShellNoCC {
          packages = with pkgs; [
            uv

            basedpyright
            black
          ];

          shellHook = /* bash */ ''
            if [[ -f pyproject.toml ]]; then
              uv sync --managed-python --no-install-project --quiet
            else
              uv venv --managed-python --quiet
            fi

            source .venv/bin/activate

            if [[ ! -f pyproject.toml && -f requirements.txt ]]; then
              uv pip sync requirements.txt --quiet
            fi

            echo -e "\e[34m\e[0m Python environment ready"
          '';
        };
      }
    );
}
