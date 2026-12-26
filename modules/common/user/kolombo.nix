{inputs, ...}: {
  imports = [inputs.kolombo.homeManagerModules.default];

  programs.kolombo.enable = true;
}
