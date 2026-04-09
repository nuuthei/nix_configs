{ config, pkgs, ... }:

{
  home.username = "nora";
  home.homeDirectory = "/home/nora";

  home.stateVersion = "25.11";

  fonts.fontconfig.enable = true;

  home.packages = [
    pkgs.nerd-fonts.comic-shanns-mono
  ];

  # GNOME app settings via dconf
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      monospace-font-name = "ComicShannsMono Nerd Font 12";
    };
  };

  # Configure git
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Noora Kuosa";
        email = "noora.kuosa@aalto.fi";
      };
      init.defaultBranch = "main";
    };
  };

  programs.helix = {
    enable = true;
    settings = {
      theme = "nord";
      editor.cursor-shape = {
        normal = "block";
        insert = "bar";
        select = "underline";
      };
    };
    languages.language = [
      {
        name = "nix";
        auto-format = true;
        formatter.command = "${pkgs.nixfmt}/bin/nixfmt";
      }
      {
        name = "c";
        auto-format = false;
      }
      {
        name = "rust";
        auto-format = false;
      }
      {
        name = "cpp";
        auto-format = false;
      }
    ];
    themes = {
      nord = {
        "inherits" = "nord";
        "ui.background" = { };
      };
    };
  };

  programs.home-manager.enable = true;
}
