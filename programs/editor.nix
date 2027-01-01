{ pkgs, ... }:
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscodium;
    extensions = with pkgs.vscode-extensions; [
      editorconfig.editorconfig
      formulahendry.auto-close-tag
      formulahendry.auto-rename-tag
      jnoortheen.nix-ide
      prettier.prettier-vscode
    ];
  };
}
