{
  pkgs,
  inputs,
  ...
}: let
  lsp = with pkgs.unstable; [
    gotools
    gopls

    nil
    nixd

    biome
    lua-language-server

    svelte-language-server
    astro-language-server
    emmet-language-server
    tailwindcss-language-server
    typescript-language-server
    vscode-langservers-extracted

    angular-language-server
    python313Packages.python-lsp-server
  ];

  formatter = with pkgs.unstable; [
    gofumpt
    stylua
    alejandra
    prettierd
  ];
in {
  environment.systemPackages = with pkgs; [
    gcc
    tree-sitter
  ];

  users.users.ony.packages = lsp ++ formatter;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    package = inputs.neovim-nightly.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };
}
