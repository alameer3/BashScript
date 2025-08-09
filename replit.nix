{ pkgs }: {
    deps = [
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