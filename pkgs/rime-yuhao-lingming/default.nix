{
  lib,
  stdenvNoCC,
  fetchurl,
  nix-update-script,
  unzip,
  customConfig ? { },
}:
(import ../rime-yuhao/mk-scheme.nix {
  inherit lib stdenvNoCC fetchurl nix-update-script unzip;
}) {
  schemeName = "lingming";
  order = 1;
  version = "3.13.0";
  hash = "sha256-PMQB1Di/fPaaQbCem3TyzqQ/gX46vTgGT93u12Eod4M=";
  description = "Yuhao Lingming Chinese input method schema for Rime";
  inherit customConfig;
  customConfigFile = ./custom-config.nix;

  schemas = [
    {
      schema = "yuling";
      label = "灵明";
    }
    {
      schema = "yuling_fluency";
      label = "灵明·语流";
    }
    {
      schema = "yuling_essence";
      label = "灵明·纯净";
    }
    {
      schema = "yuling_pop";
      label = "灵明·顶真";
    }
    {
      schema = "yuling_extreme";
      label = "灵明·五行";
    }
  ];
}
