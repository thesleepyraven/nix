{ pkgs, ... }:
{
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
  programs.git = {
    enable = true;
    lfs.enable = true;
  };
  programs.localsend.enable = true;
  programs.nix-ld.enable = true;

  fonts.enableDefaultPackages = true;
  fonts.fontDir.enable = true;
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    noto-fonts-emoji-blob-bin
    noto-fonts-monochrome-emoji
  ];

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };

  environment.systemPackages = with pkgs; [
    android-studio
    distrobox
    gh
    mpv
    onlyoffice-desktopeditors
    sbctl
    unzip
    wget
    zip
  ];

}
