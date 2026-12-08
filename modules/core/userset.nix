{ config, pkgs, lib, username, ... }:

let
  cfg = config.my.autoLogin;
in
{
  options.my.autoLogin = {
    enable = lib.mkEnableOption "Enable automatic login";
  };

  config = {
    # -- Настройки пользователя
    programs.zsh.enable = true;

    users.users.${username} = {
      isNormalUser = true;
      description = username;
      extraGroups = [ "networkmanager" "wheel" "storage" "disk" "plugdev" "libvirtd" "kvm" "video" "docker" ];
      shell = pkgs.zsh;
    };

    users.groups.video = {};

    # Автологин
    services.displayManager.autoLogin = lib.mkIf cfg.enable {
      enable = false;
      user = username;
    };
    services.greetd = {
        enable = true;
        settings = {
           default_session = {
             command = "${pkgs.tuigreet}/bin/tuigreet --cmd ${config.programs.niri.package}/bin/niri-session --greeting 'Welcome to NixOS!' --asterisks --remember --remember-user-session --time --power-shutdown 'systemctl poweroff' --power-reboot 'systemctl reboot' --theme 'border=blue;text=d5c4a1;prompt=green;time=red;action=d5c4a1;button=yellow;container=black;input=d5c4a1'";
           };
         };
       };

    services.displayManager.sddm = {
      enable = false;
      wayland.enable = true;
    };
  };
}
