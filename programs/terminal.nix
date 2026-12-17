{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    openssl # some apps depends on it
    zsh-vi-mode
  ];

  users.users.ony.packages = with pkgs.unstable; [
    atuin
    eza # ls but wit icons
    starship # prompt
    cava
    fastfetch

    gh # github cli tool

    # yazi
    superfile

    jq
    ripgrep
    fzf
    fd
    killport

    lazydocker

    rtk
  ];

  # services.atuin.enable = true;

  programs = {
    mosh.enable = true;
    zoxide.enable = true;
    lazygit.enable = true;
    zsh = {
      enable = true;
      enableCompletion = true;
      ohMyZsh.enable = true;
      interactiveShellInit = ''
        source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh
      '';
      syntaxHighlighting.enable = true;
    };

    direnv = {
      enable = true;
      settings = {
        global = {
          log_filter = "^$";
          hide_env_diff = true;
        };
      };
    };
  };
}
