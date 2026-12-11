{ pkgs, ... }:
{
  home.packages = with pkgs; [
    intellij-idea
  ];

  atlas.jetbrains.enable = true;
}
