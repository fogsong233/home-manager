{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    starship
  ];

  programs.starship = {
    enable = true;
    enableNushellIntegration = true;
    settings = fromTOML (builtins.readFile ../extra/spaceship.toml);
  };
}
