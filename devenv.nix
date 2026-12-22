{ pkgs, ... }:

{
  # GHC and cabal come from nixpkgs; Hackage dependencies are resolved by cabal.
  languages.haskell = {
    enable = true;
    stack.enable = false;
    # Avoids compiling HLS from source.
    lsp.package = pkgs.haskell-language-server;
  };

  # HLS runs GHC's preprocessors itself, so they must be on PATH; cabal builds its own copy.
  packages = [ pkgs.haskellPackages.hspec-discover ];

  git-hooks.hooks = {
    fourmolu.enable = true;
    hlint.enable = true;
    cabal-gild.enable = true;
    nixfmt.enable = true;
  };

  enterTest = ''
    cabal test all
  '';
}
