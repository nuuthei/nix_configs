{
  pkgs,
  lib,
  config,
  ...
}:
{
  # https://devenv.sh/languages/
  languages.typst.enable = true;

  packages = [
    pkgs.tinymist
  ];

  # See full reference at https://devenv.sh/reference/options/
}
