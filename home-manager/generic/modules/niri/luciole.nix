{ inputs, pkgs, ... }: {
  programs.luciole = {
    enable = true;
  };

  xdg.portal = {
    enable = true;

    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.xdg-desktop-portal-gtk
    ];

    config.niri = {
      default = [
        "gtk"
        "gnome"
        "wlr"
      ];
      "org.freedesktop.impl.portal.FileChooser" = [
        "luciole"
        "gtk"
      ];
    };
  };
}
