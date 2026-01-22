{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    git
  ];

  programs.git = {
    enable = true;
    userName = "fogsong233";
    userEmail = "fogsong233@gmail.com";
    settings = {
      core = {
        editor = "vim";
      };
    };
  };
}
