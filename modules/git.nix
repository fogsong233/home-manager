{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    git
  ];

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "fogsong233";
        email = "fogsong233@gmail.com";
      };
      core.editor = "nvim";
    };
  };
}
