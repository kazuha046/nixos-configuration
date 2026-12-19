{ inputs, pkgs-unstable, ... }:

let
  cordial-pkg = inputs.cordial.packages.${pkgs-unstable.stdenv.hostPlatform.system}.cordial;

  cordial-wrapped = pkgs-unstable.symlinkJoin {
    name = "cordial";
    paths = [ cordial-pkg ];
    nativeBuildInputs = [ pkgs-unstable.makeWrapper ];
    postBuild = ''
      for bin in cordial cordial-run cordial-shell cordial-session cordial-rosemary; do
        if [ -e "$out/bin/$bin" ] || [ -L "$out/bin/$bin" ]; then
          rm -f "$out/bin/$bin"
          makeWrapper "${cordial-pkg}/bin/$bin" "$out/bin/$bin" \
            --prefix GIO_EXTRA_MODULES : "${pkgs-unstable.glib-networking}/lib/gio/modules"
        fi
      done
    '';

  };
in
{
  home.packages = [
    cordial-wrapped
  ];
}
