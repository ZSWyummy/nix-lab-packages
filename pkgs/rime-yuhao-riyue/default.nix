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
  schemeName = "riyue";
  order = 0;
  version = "3.13.0";
  hash = "sha256-XyaGa6I7ieSFga7JqG7NvjanqtuW8FkRRxtU5KGWR4A=";
  description = "Yuhao Riyue Chinese input method schema for Rime";
  inherit customConfig;
  customConfigFile = ./custom-config.nix;

  schemas = [
    {
      schema = "yuming";
      label = "日月·大明";
    }
    {
      schema = "yuming_tw";
      label = "日月·传统";
    }
    {
      schema = "yuming_essence";
      label = "日月·整句";
    }
  ];
}
