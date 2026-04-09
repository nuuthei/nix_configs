{
  pkgs,
  lib,
  config,
  ...
}:
{
  # https://devenv.sh/languages/
  languages.c.enable = true;

  # Standard POSIX build and development tools
  packages = [
    pkgs.gcc
    pkgs.gnumake
    pkgs.pkg-config
    pkgs.gdb
  ];
}
