{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    # carapace
    # for completion
    inshellisense
    bash
    zsh
  ];

  programs.carapace = {
    enable = true;
    enableNushellIntegration = true;
  };

  home.sessionVariables = {
    CARAPACE_BRIDGES = "zsh,fish,bash,inshellisense";
  };
}
