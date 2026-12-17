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
  schemeName = "xingchen";
  order = 3;
  version = "3.13.0";
  hash = "sha256-Y9WQiDy/I1cipHAjanC+vFRA6ZkbMKooQXarT1cdrNA=";
  description = "Yuhao Xingchen Chinese input method schema for Rime";
  inherit customConfig;
  customConfigFile = ./custom-config.nix;

  schemas = [
    {
      schema = "yustar";
      label = "星陈·繁简通打";
    }
    {
      schema = "yustar_sc";
      label = "星陈·陆标简码";
    }
    {
      schema = "yustar_tw";
      label = "星陈·台标简码";
    }
  ];
}
