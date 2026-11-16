{ pkgs, ... }:
{
  home.packages = [
    pkgs.unityhub
    pkgs.proxychains
  ];
}
