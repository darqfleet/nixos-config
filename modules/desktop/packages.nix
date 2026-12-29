
{config, pkgs, ...}:

{
  environment.systemPackages = with pkgs; [
  vim
  wget
  git
  telegram-desktop
#  jetbrains.pycharm
#  jetbrains.clion
  openfortivpn
  megasync
  spotify
  obs-studio
  celluloid
  neovim
  remmina
  inkscape
  kdePackages.okular
  darktable
  ];
}
