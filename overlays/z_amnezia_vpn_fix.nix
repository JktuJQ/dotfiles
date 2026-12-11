{ inputs }:
final: prev: {
  amnezia-vpn = prev.amnezia-vpn.overrideAttrs (oldAttrs: {
    preConfigure = (oldAttrs.preConfigure or "") + /* bash */ ''
      export PROD_AGW_PUBLIC_KEY="$(printf '%s' "$PROD_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
      export DEV_AGW_PUBLIC_KEY="$(printf '%s' "$DEV_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
    '';
  });
}
