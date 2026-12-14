{
  pkgs,
  inputs,
  ...
}: let
  resyntax-bin = pkgs.writeShellScriptBin "resyntax" ''
    exec ${pkgs.racket}/bin/racket -l- resyntax/cli.rkt "$@"
  '';
  codelldb-bin = pkgs.writeShellScriptBin "codelldb" ''
    exec ${pkgs.vscode-extensions.vadimcn.vscode-lldb}/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb "$@"
  '';
in {
  home.packages = with pkgs; [
    # Nix
    nixd
    alejandra
    # Lua
    stylua
    lua-language-server
    # Typst
    typst
    tinymist
    typstyle
    # C
    clang-tools
    lldb
    # Racket
    racket
    resyntax-bin
    # Python
    python3
    python313Packages.pytest_7
    pyright
    ruff
    black
    uv
    # Javascript / Typescript
    nodejs
    typescript
    prettier
    typescript-language-server
    # Java
    jdt-language-server
    google-java-format
    jdk17
    # SAT
    z3
    graphviz
    # Rust
    rust-analyzer
    rustc
    cargo
    clippy
    rustfmt
    pkg-config
    codelldb-bin
    # Lean
    lean4
    # Rocq
    rocqPackages_9_1.coq
    rocqPackages_9_1.coq-lsp
    rocqPackages_9_1.stdpp
    rocqPackages_9_1.stdlib
    # Haskell
    ghc
    cabal-install
    haskell-language-server
    fourmolu
    # LaTeX
    texliveFull
    fontconfig
    texlab
    # Dafny
    dafny

    # PostgreSQL
    sqls
    pgformatter

    # Development
    tree-sitter
    xclip
    lazydocker
    docker
    docker-compose
    inputs.codex-cli-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
    claude-code
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    SUDO_EDITOR = "nvim";
    VISUAL = "nvim";
    RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
  };

  programs.neovim = {
    enable = true;
    withRuby = false;
    withPython3 = false;
  };
  xdg.configFile."nvim" = {
    source = ./.;
    recursive = true;
  };
}
