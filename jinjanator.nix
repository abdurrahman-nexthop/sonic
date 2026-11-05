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
  version = "26.3.0";
  format = "pyproject";

  src = fetchPypi {
    inherit pname version;
    sha256 = "1950d261195bfe12ac5edbbabc35a691baf820b35261eec0a9f496b31b99bc80";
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
