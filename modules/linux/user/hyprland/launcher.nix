{
  inputs,
  pkgs,
  ...
}: {
  home.packages = [inputs.launcher.packages.${pkgs.stdenv.hostPlatform.system}.default];

  # Nord, as in rofi/theme.rasi.
  xdg.configFile."launcher/config".text = ''
    dark.background: #2E3440
    dark.foreground: #D8DEE9
    dark.accent: #88C0D0
  '';
}
