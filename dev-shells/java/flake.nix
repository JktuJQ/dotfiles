{
  description = "Java development environment";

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

        javaVersion = "21"; # "17", "21"

        jdk = pkgs."jdk${javaVersion}";
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            jdk
            (maven.override { jdk_headless = jdk; })

            jdt-language-server
          ];

          JAVA_HOME = "${jdk}";

          shellHook = /* bash */ ''
            echo -e "\e[31m\e[0m Java (${javaVersion}) environment ready"
          '';
        };
      }
    );
}
