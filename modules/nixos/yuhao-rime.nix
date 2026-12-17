{ self }:
{ config, lib, pkgs, ... }:
let
  cfg = config.programs.yuhao-rime;
  yuhao = import ../common/yuhao-rime-lib.nix { inherit self pkgs cfg; };

  defaultCustom = pkgs.writeTextDir "share/rime-data/default.custom.yaml" (
    yuhao.defaultCustomText
  );

  customFiles = lib.mapAttrsToList (
    schema: text:
    pkgs.writeTextDir "share/rime-data/${schema}.custom.yaml" text
  ) yuhao.customTexts;

  rimeAddon = pkgs.fcitx5-rime.override {
    rimeDataPkgs =
      [ pkgs.rime-data ] ++ yuhao.selectedPackages ++ [ defaultCustom ] ++ customFiles;
  };
in
{
  imports = [ ../common/yuhao-rime-options.nix ];

  config = lib.mkIf cfg.enable (lib.mkMerge [
    {
      assertions = yuhao.assertions;

      i18n.inputMethod.enable = lib.mkDefault true;
      i18n.inputMethod.type = lib.mkDefault "fcitx5";
      i18n.inputMethod.fcitx5.addons =
        lib.mkAfter ([ rimeAddon ] ++ lib.optional yuhao.installThemePackage yuhao.themePackage);
    }

    (lib.mkIf (yuhao.classicuiSettings != { }) {
      i18n.inputMethod.fcitx5.settings.addons.classicui.globalSection =
        yuhao.classicuiSettings;
    })
  ]);
}
