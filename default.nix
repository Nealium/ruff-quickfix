{pkgs ? import <nixpkgs> { },}:

let
  lib = pkgs.lib;
  py = pkgs.python314.pkgs;
  pyproject = builtins.fromTOML (builtins.readFile ./pyproject.toml);
in

py.buildPythonPackage {
  pname = pyproject.project.name;
  version = pyproject.project.version;
  pyproject = true;

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      ./pyproject.toml
      ./src
      ./README.md
      ./LICENSE
    ];
  };

  build-system = [ py.uv-build ];

  dependencies = with py; [
    click
    ruff
  ];

  pythonImportsCheck = [ "ruff_quickfix" ];

  meta = {
    mainProgram = pyproject.project.name or "";
    description = pyproject.project.description or "";
    maintainers = [
      {
        name = "Neal Joslin";
        email = "neal@joslin.io";
        github = "nealium";
        githubId = 7839406;
      }
    ];
  };
}
