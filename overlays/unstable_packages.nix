{ inputs }:
let
  packagesFromUnstable = [
    "luciole"
    "codex"
    "amnezia-vpn"
    # "neovim"
    # "kitty"
    # "yazi"
  ];
in
_final: prev:
let
  unstable = import inputs.nixpkgs-unstable {
    system = prev.stdenv.hostPlatform.system;
    config = prev.config or { };
  };
in
builtins.listToAttrs (
  map (name: {
    inherit name;
    value = unstable.${name};
  }) packagesFromUnstable
)
