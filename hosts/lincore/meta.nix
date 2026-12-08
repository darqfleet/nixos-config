{
  hostName = "lincore"; # Сменить на желаемыйlineew
  userName = "darqfleet"; # Имя пользователя (Home-Manager)
  gpuType = "nvidia";          # intel | amd | nvidia | vm
  # role = "desktop";           # desktop | server | vm  # ничего из этого пока не используется
  timeZone = "Europe/Warsaw"; # Часовой пояс
  defaultLocale = "en_US.UTF-8"; # Дефолтная локаль
  diskEnable = false;          # false — если чужой hardware / своя разметка
  system = "x86_64-linux"; # Архитектура системы
  gitName = "darqfleet";        # Git: имя пользователя (заглушка)
  gitEmail = "darqfleet@gmail.com"; # Git: email (заглушка)
  portprotonEnable = false; # PortProtonQt — по умолчанию выключен
}
