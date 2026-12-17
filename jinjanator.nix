{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  hatch-fancy-pypi-readme,
  hatch-vcs,
  attrs,
  jinja2,
  jinjanator-plugins,
  python-dotenv,
  pyyaml,
  typing-extensions,
}:

buildPythonPackage rec {
  pname = "jinjanator";
  version = "26.4.1";
  format = "pyproject";

  src = fetchPypi {
    inherit pname version;
    sha256 = "1de403e575ab24d85fd3eafad39b06c26b67d085f12dfcddc9681d993c4d1a0d";
  };

  nativeBuildInputs = [
    hatchling
    hatch-fancy-pypi-readme
    hatch-vcs
  ];

  propagatedBuildInputs = [
    attrs
    jinja2
    python-dotenv
    pyyaml
    jinjanator-plugins
    typing-extensions
  ];

  meta = {
    homepage = "https://github.com/kpfleming/jinjanator";
    description = "Jinja2 Command-Line Tool";
    mainProgram = "j2";
    license = lib.licenses.asl20;
    longDescription = ''
      J2Cli is a command-line tool for templating in shell-scripts,
      leveraging the Jinja2 library.
    '';
    maintainers = with lib.maintainers; [
      abuibrahim
    ];
  };
}
