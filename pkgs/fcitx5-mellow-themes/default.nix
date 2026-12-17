{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  jdupes,
  unstableGitUpdater,
  # Upstream ships 1x and 2x variants with the same theme names.
  # "1x"/"2x" install one scale under upstream names; "all" installs both,
  # renaming the 2x set to <name>-2x (dark: <name>-2x-dark) so they can coexist.
  scale ? "1x",
}:

if !(lib.elem scale [ "1x" "2x" "all" ]) then
  throw "fcitx5-mellow-themes: scale 必须是 \"1x\"、\"2x\" 或 \"all\"，当前为 ${scale}"
else
  let
    colorways = [
      "youlan"
      "graphite"
      "sakura"
      "vermilion"
      "wechat"
    ];
    densities = [
      "mellow"
      "mellow-compact"
    ];
    base1x = lib.concatMap (color: map (density: "${density}-${color}") densities) colorways;
    themeNames =
      if scale == "2x" then
        base1x
      else if scale == "all" then
        base1x ++ map (name: "${name}-2x") base1x
      else
        base1x;
    # Every base name has a light and a -dark theme directory.
    themeDirs = lib.concatMap (name: [
      name
      "${name}-dark"
    ]) themeNames;
  in
  stdenvNoCC.mkDerivation (finalAttrs: {
    pname = "fcitx5-mellow-themes";
    version = "0-unstable-2026-11-25";

    src = fetchFromGitHub {
      owner = "sanweiya";
      repo = "fcitx5-mellow-themes";
      rev = "682af8f56b24fffbe0b4969d7514e8035382cba4";
      hash = "sha256-g9B8M5dTktF9RNL6yObhg2xa/9ybO4SVjWlYgC0rokM=";
    };

    nativeBuildInputs = [ jdupes ];

    installPhase = ''
      runHook preInstall

      mkdir -p $out/share/fcitx5/themes

      if [ ${lib.escapeShellArg scale} != "2x" ]; then
        cp -r mellow/mellow-* $out/share/fcitx5/themes/
        cp -r mellow-compact/mellow-compact-* $out/share/fcitx5/themes/
      fi

      if [ ${lib.escapeShellArg scale} = "2x" ]; then
        cp -r mellow-2x/mellow-* $out/share/fcitx5/themes/
        cp -r mellow-compact-2x/mellow-compact-* $out/share/fcitx5/themes/
      elif [ ${lib.escapeShellArg scale} = "all" ]; then
        for d in mellow-2x/mellow-* mellow-compact-2x/mellow-compact-*; do
          name=$(basename "$d")
          case "$name" in
            *-dark) target="''${name%-dark}-2x-dark" ;;
            *) target="$name-2x" ;;
          esac
          cp -r "$d" "$out/share/fcitx5/themes/$target"
          sed -i 's/^Name=.*/& (2x)/' "$out/share/fcitx5/themes/$target/theme.conf"
        done
      fi

      jdupes --quiet --link-soft --recurse $out/share

      runHook postInstall
    '';

    passthru = {
      inherit themeNames themeDirs;
      updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
    };

    meta = {
      description = "Aesthetic, modern fcitx5 theme featuring rounded rectangle design";
      longDescription = ''
        Mellow is a collection of rounded-rectangle fcitx5 themes. By default
        the package installs the 1x normal and compact theme sets. Pass
        `scale = "2x"` for X11 HiDPI assets, or `scale = "all"` to install both
        1x and 2x sets (2x directories get a `-2x` suffix).
      '';
      homepage = "https://github.com/sanweiya/fcitx5-mellow-themes";
      license = lib.licenses.bsd2;
      platforms = lib.platforms.all;
    };
  })
