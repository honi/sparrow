{ pkgs, ... }:

{
  # GHC and cabal come from nixpkgs; Hackage dependencies are resolved by cabal.
  languages.haskell = {
    enable = true;
    stack.enable = false;
    lsp.package = pkgs.haskell-language-server; # Avoids compiling HLS from source.
  };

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
