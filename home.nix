{ config, pkgs, namespace, ... }: 
let 
  # allow editing of files outside of the nix store
  link = config.lib.file.mkOutOfStoreSymlink;
  username = builtins.getEnv "USER";

in
{
  
  # import my custom configuations
  imports = [
    ../neovim-nvim
    ../tmux
    ../bash
  ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    packages = with pkgs; [
        git 
        lazygit 
    ];
    stateVersion = "22.11";
  };

  programs = {
     home-manager = { # required for home-manager to manage itself?
        enable = true;
     };
     zoxide = { 
        enable = true;
        enableBashIntegration = true;
     };
  };

}
