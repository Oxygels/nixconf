{
  config,
  pkgs,
  ...
}:
{
  programs.neovim = {
    enable = true;
    # jsregexp for LuaSnip regex transforms. Pinned because building it
    # (LuaSnip's make step) needs a C compiler, which NixOS doesn't provide by
    # default; the LuaSnip build is disabled in lua/plugins/nixpkgs.lua.
    extraLuaPackages = ps: [ ps.jsregexp ];
    # LSP servers, formatters and linters, available on the wrapped nvim's PATH
    extraPackages = with pkgs; [
      # treesitter parsers are compiled at runtime by nvim-treesitter
      gcc
      tree-sitter
      # nix
      statix
      nixd
      nixfmt
      # go
      go
      gopls
      gofumpt
      gotools
      golangci-lint
      delve
      gomodifytags
      impl
      # rust
      cargo
      rust-analyzer
      rustfmt
      clippy
      # python
      python3
      basedpyright
      # json / yaml
      vscode-langservers-extracted
      yaml-language-server
      # markdown
      marksman
      markdownlint-cli2
      # tailwind
      tailwindcss-language-server
      # lua
      lua-language-server
      stylua
    ];
  };

  # Deploy config files individually so ~/.config/nvim stays a real directory
  # (lazy.nvim writes lazyvim.json into it).
  xdg.configFile = {
    "nvim/init.lua".source = ./config/nvim/init.lua;
    "nvim/lua".source = ./config/nvim/lua;
    "nvim/snippets".source = ./config/nvim/snippets;
    # Links to the repo checkout, not the store, so :Lazy update can write it.
    # ~/.local/state/nixconf points at the checkout; scripts/switch.sh sets it.
    "nvim/lazy-lock.json".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.local/state/nixconf/modules/home/core/config/nvim/lazy-lock.json";
  };
}
