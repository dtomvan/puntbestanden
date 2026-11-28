{
  flake.modules.nixvim.default = { pkgs, ... }: {
    plugins.rustaceanvim = {
      enable = true;
      package = pkgs.vimPlugins.rustaceanvim.overrideAttrs {
        doCheck = false;
        doInstallCheck = false;
      };
    };
  };
}
