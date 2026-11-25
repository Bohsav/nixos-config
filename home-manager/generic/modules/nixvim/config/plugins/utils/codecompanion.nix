{ pkgs, ... }: {
  nixpkgs.config.allowUnfree = true;

  plugins.copilot-lua = {
    enable = true;
  };

  plugins.codecompanion = {
    enable = true;
  };
}
