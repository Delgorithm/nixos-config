{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # system info
    fastfetch

    # files and archives
    nnn
    zip
    xz
    unzip
    p7zip
    zstd
    file
    which
    tree
    direnv

    # search and text
    ripgrep
    jq
    yq-go
    eza
    fzf
    gnused
    gnutar
    gawk
    glow

    # network
    mtr
    iperf3
    dnsutils
    ldns
    aria2
    socat
    nmap
    ipcalc

    # monitoring and debugging
    btop
    iotop
    iftop
    strace
    ltrace
    lsof
    sysstat

    #hardware
    lm_sensors
    ethtool
    pciutils
    usbutils

    # other
    gnupg
    nix-output-monitor
    hugo
    cowsay
    nixd
    nixfmt

    # languages
    nodejs_24
    pnpm
    elixir

    # formatter
    prettier
    nixfmt

  ];
}
