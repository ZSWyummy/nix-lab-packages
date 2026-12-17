{
  description = "Personal Nix packages: Yuhao input method Rime schemas, fcitx5 themes and GenOffice";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { self, nixpkgs, ... }:
    let
      forAllSystems = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;

      yuhaoSchemeNames = import ./pkgs/rime-yuhao/scheme-names.nix;

      rimePackagesFor =
        pkgs:
        nixpkgs.lib.listToAttrs (
          map (name: {
            name = "rime-yuhao-${name}";
            value = pkgs.callPackage (./pkgs + "/rime-yuhao-${name}") { };
          }) yuhaoSchemeNames
        );

      mellowThemesFor =
        pkgs:
        {
          fcitx5-mellow-themes = pkgs.callPackage ./pkgs/fcitx5-mellow-themes { };
        };

      # GenOffice 打包的是 Linux deb 包，只在 Linux 上提供。
      genofficePackagesFor =
        pkgs:
        nixpkgs.lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
          genoffice = pkgs.callPackage ./pkgs/genoffice { };
        };

      packagesFor = pkgs: rimePackagesFor pkgs // mellowThemesFor pkgs // genofficePackagesFor pkgs;

      rimeOverlay = final: _prev: rimePackagesFor final;
      mellowOverlay = final: _prev: mellowThemesFor final;
      # 不在 overlay 里读取 final.stdenv（会与 overlays.default 反复求值），用 prev 判断平台。
      genofficeOverlay = final: prev: nixpkgs.lib.optionalAttrs prev.stdenv.hostPlatform.isLinux {
        genoffice = final.callPackage ./pkgs/genoffice { };
      };
    in
    {
      # The Rime data is unfree (CC BY-NC-ND 4.0), so allow it for the
      # packages exposed by this flake. Consumers using the overlay still
      # need their own `allowUnfree` setting.
      packages = forAllSystems (
        system:
        packagesFor (
          import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          }
        )
      );

      # `overlays.default` adds everything; the smaller overlays are for
      # consumers that only want a subset (and avoid overriding nixpkgs' own
      # fcitx5-mellow-themes when not needed).
      overlays = {
        default = final: prev: rimeOverlay final prev // mellowOverlay final prev // genofficeOverlay final prev;
        rime-yuhao = rimeOverlay;
        fcitx5-mellow-themes = mellowOverlay;
        genoffice = genofficeOverlay;
      };

      lib = {
        # Render a Rime `patch` mapping as YAML that Rime can consume.
        # JSON is used because it is valid YAML and avoids a build-time
        # YAML generator dependency.
        toRimeCustomYaml = settings: builtins.toJSON { patch = settings; } + "\n";
      };

      nixosModules.yuhao-rime = import ./modules/nixos/yuhao-rime.nix { inherit self; };
      homeManagerModules.yuhao-rime = import ./modules/home-manager/yuhao-rime.nix { inherit self; };
    };
}
