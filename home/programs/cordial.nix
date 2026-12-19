{ inputs, pkgs-unstable, ... }:

{
  home.packages = [
    inputs.cordial.packages.${pkgs-unstable.stdenv.hostPlatform.system}.cordial
  ];
}
