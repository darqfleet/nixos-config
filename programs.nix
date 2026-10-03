
{config, pkgs, ...}:

{
  environment.systemPackages = with pkgs; [
  vim
  wget
  git
  telegram-desktop
  jetbrains.pycharm
  jetbrains.clion
  openfortivpn
  megasync
  spotify
  obs-studio
  flameshot
  celluloid
  anydesk
  neovim
  darktable
  libreoffice
  remmina
  inkscape
  ];
}
