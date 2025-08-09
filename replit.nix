{ pkgs }: {
    deps = [
      pkgs.xfce.xfce4-terminal
      pkgs.xfce.xfce4-settings
      pkgs.xfce.xfce4-session
      pkgs.xfce.xfce4-panel
        pkgs.xorg.xorgserver
        pkgs.xorg.xf86videovesa
        pkgs.xfce4
        pkgs.git
        pkgs.wget
        pkgs.curl
        pkgs.python3
        pkgs.nodejs
        pkgs.nettools
    ];
}