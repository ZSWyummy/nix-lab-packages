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
  schemeName = "qingyun";
  order = 2;
  version = "3.13.0";
  hash = "sha256-llMeUCtdtg8aeSerUADNNctmmk1IpNB9WrBgLBr5B4A=";
  description = "Yuhao Qingyun Chinese input method schema for Rime";
  inherit customConfig;
  customConfigFile = ./custom-config.nix;

  schemas = [
    {
      schema = "yujoy";
      label = "卿云·繁简通打";
    }
    {
      schema = "yujoy_sc";
      label = "卿云·陆标简码";
    }
    {
      schema = "yujoy_tw";
      label = "卿云·台标简码";
    }
    {
      schema = "yujoy_fluency";
      label = "卿云·全码连打";
    }
    {
      schema = "yujoy_full";
      label = "卿云·全码单字";
    }
  ];
}
