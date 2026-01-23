{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    nushell
  ];

  programs.nushell = {
    enable = true;
    settings = {
      show_banner = false;
      rm.always_trash = true;

      completions = {
        algorithm = "fuzzy";
      };
    };
    shellAliases = {
      g = "git";
      ll = "ls -l";
      ga = "git add";
      gc = "git commit -m";
      gp = "git push";
    };
  };
}
