{ pkgs, ... }:

{
  name = "ruff-qf";

  # https://devenv.sh/packages/
  packages = [
    pkgs.git
    pkgs.just
  ];

  # https://devenv.sh/languages/
  languages.python = {
    enable = true;
    package = pkgs.python314;
    uv = {
      enable = true;
      sync.enable = true;
      sync.allGroups = false;
      sync.groups = [ "dev" "test" ];
      sync.allExtras = false;
      sync.extras = [];
    };
  };

  # https://devenv.sh/scripts/
  scripts.qf.exec = "uv run ruff-quickfix";
  scripts.test.exec = "uv run pytest";
  scripts.full_test.exec = "uv run tox run";
  scripts.build.exec = "uv build";

  # https://devenv.sh/outputs/
  outputs = {
    ruff-quickfix = pkgs.callPackage ./. {};
  };

  # See full reference at https://devenv.sh/reference/options/
}
