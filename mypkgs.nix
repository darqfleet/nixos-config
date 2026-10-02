
{config, pkgs, ...}:

{
  environment.systemPackages = with pkgs; [
  vim
  wget
  telegram-desktop
  jetbrains.pycharm
  jetbrains.clion
  openfortivpn
  megasync
  spotify
  obs-studio
  flameshot
  celluloid
  rustup
  anydesk
  neovim
  darktable
  vimPlugins.vim-nix
  libreoffice
  remmina
  inkscape
  ];
}
