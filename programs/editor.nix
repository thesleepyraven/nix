{ pkgs, ... }:
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscodium;
    extensions = with pkgs.vscode-extensions; [
      bbenoist.nix
      editorconfig.editorconfig
      formulahendry.auto-close-tag
      formulahendry.auto-rename-tag
      prettier.prettier-vscode
    ];
  };
}
