{ self }:
{ config, lib, pkgs, ... }:
let
  cfg = config.programs.yuhao-rime;
  yuhao = import ../common/yuhao-rime-lib.nix { inherit self pkgs cfg; };

  rimeFiles =
    {
      "fcitx5/rime/default.custom.yaml".text = yuhao.defaultCustomText;
    }
    // lib.mapAttrs' (
      schema: text: lib.nameValuePair "fcitx5/rime/${schema}.custom.yaml" { inherit text; }
    ) yuhao.customTexts;

  rimeFileState = builtins.hashString "sha256" (
    builtins.toJSON {
      packages = map (package: package.outPath) yuhao.selectedPackages;
      files = lib.mapAttrs (_name: value: value.text or "") rimeFiles;
    }
  );

  themeFiles = lib.optionalAttrs yuhao.installThemePackage (
    lib.listToAttrs (
      map (
        name:
        lib.nameValuePair "fcitx5/themes/${name}" {
          source = "${yuhao.themePackage}/share/fcitx5/themes/${name}";
        }
      ) yuhao.themePackage.themeDirs
    )
  );

  useHmFcitxSettings =
    config.i18n.inputMethod.enable && config.i18n.inputMethod.type == "fcitx5";

  rimeAddon = pkgs.fcitx5-rime.override {
    rimeDataPkgs = [ pkgs.rime-data ] ++ yuhao.selectedPackages;
  };
in
{
  imports = [ ../common/yuhao-rime-options.nix ];

  config = lib.mkIf cfg.enable (lib.mkMerge [
    {
      assertions = yuhao.assertions;

      xdg.dataFile = rimeFiles // themeFiles // {
        "fcitx5/rime/.nix-rime-state".text = rimeFileState + "\n";
      };

      home.activation.yuhaoRimeCleanBuild = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
        rimeDir="$HOME/.local/share/fcitx5/rime"
        stateFile="$HOME/.cache/yuhao-rime-state"
        if [ -r "$rimeDir/.nix-rime-state" ]; then
          newState="$(cat "$rimeDir/.nix-rime-state")"
          oldState="$(cat "$stateFile" 2>/dev/null || true)"
          if [ "$newState" != "$oldState" ]; then
            run rm -rf "$rimeDir/build"
            run mkdir -p "$(dirname "$stateFile")"
            printf '%s\n' "$newState" > "$stateFile"
          fi
        fi
      '';
    }

    (lib.mkIf useHmFcitxSettings {
      i18n.inputMethod.fcitx5.addons = lib.mkAfter [ rimeAddon ];
    })

    (lib.mkIf (useHmFcitxSettings && yuhao.classicuiSettings != { }) {
      i18n.inputMethod.fcitx5.settings.addons.classicui.globalSection =
        yuhao.classicuiSettings;
    })

    (lib.mkIf (!useHmFcitxSettings && yuhao.classicuiSettings != { }) {
      xdg.configFile."fcitx5/conf/classicui.conf".text = yuhao.classicuiText;
    })
  ]);
}
