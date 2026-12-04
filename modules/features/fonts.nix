# System-wide fonts.

{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    maple-mono.NF # "Maple Mono NF"
  ];
}
