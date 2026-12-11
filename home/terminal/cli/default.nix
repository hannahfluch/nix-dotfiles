{ pkgs, extra, ... }:
{
  imports = [
    ./fzf.nix
    ./metasploit.nix
    ./wine.nix
    ./rclone.nix
    ./podman.nix
    ./n.nix
    ./s.nix
    ./quickemu.nix
    ./distrobox.nix
    ./gdb.nix
  ];

  home.packages =
    with pkgs;
    [
      # cli essentails
      wl-clipboard
      fd
      ripgrep
      fastfetch
      tokei
      tlrc
      screen
      podman
      podman-compose
      unp
      file
      man-pages
      man-pages-posix
      traceroute
      bottom
      zip
      imagemagick
      sshfs
      nettools

      # ctf
      hash_extender
      qemu
      volatility3
      rubyPackages_4_0.seccomp-tools
      nmap
      binwalk
      snicat
      binaryen
      wordlists
      gobuster
      one_gadget
      patchelf
      # dsniff upstream verison: 2.4b1 -> CVE-2026-134753
      musl.dev
      wireguard-tools
    ]
    ++ [
      extra.nix-alien
    ];

}
