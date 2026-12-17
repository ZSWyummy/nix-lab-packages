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
  schemeName = "guanghua";
  order = 4;
  version = "3.13.0";
  hash = "sha256-UNx0pbOcppnqVPwxu1uNSRx1qZrTpcseL8cAo85xTsA=";
  description = "Yuhao Guanghua Chinese input method schema for Rime";
  inherit customConfig;
  customConfigFile = ./custom-config.nix;

  schemas = [
    {
      schema = "yulight_sc";
      label = "光华·陆标简码";
    }
    {
      schema = "yulight_tc";
      label = "光华·古籍简码";
    }
    {
      schema = "yulight_tw";
      label = "光华·台标简码";
    }
  ];
}
