{
  pkgs,
  lib,
  config,
  ...
}: let
  localPkgs = import ../../../modules/packages {inherit pkgs;};
in {
  plugins.lsp = {
    enable = true;
    servers = {
      # matlab_ls.enable = true;
      nixd.enable = true;
      # basedpyright.enable = true;
      bashls.enable = true;
      clangd.enable = true;
      elixirls.enable = config.akari.extraTools.enable;
      gopls.enable = config.akari.extraTools.enable;
      kotlin_lsp = {
        enable = config.akari.extraTools.enable;
        package = localPkgs.kotlin-lsp;
        cmd = ["intellij-server" "--stdio"];
        extraOptions.single_file_support = true;
      };
      # julials.enable = config.akari.extraTools.enable;
      ocamllsp.enable = config.akari.extraTools.enable;
      metals.enable = config.akari.extraTools.enable;
      zls.enable = config.akari.extraTools.enable;
      fortls.enable = config.akari.extraTools.enable;
      pyrefly.enable = config.akari.extraTools.enable;
      ruff.enable = config.akari.extraTools.enable;
      tombi.enable = true;
      lua_ls = {
        enable = true;
        settings.Lua = {
          diagnostics = {
            globals = ["vim"];
          };
        };
      };
      tinymist = {
        enable = config.akari.extraTools.enable;
        settings = {
          exportPdf = "never";
          semanticTokens = "enable";
          typstExtraArgs = [
            "--features"
            "bundle,html"
          ];
        };
      };
    };
  };
}
