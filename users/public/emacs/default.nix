{
  username,
  inputs,
  ...
}:
{
  nixpkgs.overlays = [
    inputs.emacs-overlay.overlays.default
  ];

  home-manager.users.${username} =
    {
      pkgs,
      ...
    }:
    {

      home = {
        persistence."/persist" = {
          directories = [ ".emacs.d" ];
        };
        packages = with pkgs; [
          nixd
          graphviz
          hunspell
          hunspellDicts.en_US
          hunspellDicts.ru_RU
        ];
      };

      services.emacs = {
        enable = true;
        startWithUserSession = true;
        defaultEditor = true;
      };

      programs = {
        info.enable = true;
        emacs = {
          enable = true;
          package = (
            pkgs.emacsWithPackagesFromUsePackage {
              package = pkgs.emacs-unstable-pgtk;
              defaultInitFile = true;
              config = ./init.el;
              extraEmacsPackages = epkgs: [
                (epkgs.treesit-grammars.with-grammars (grammars: [
                  grammars.tree-sitter-nix
                ]))
              ];
            }
          );
        };
      };
    };
}
