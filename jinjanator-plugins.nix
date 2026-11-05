{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  hatch-fancy-pypi-readme,
  hatch-vcs,
  attrs,
  pluggy,
  typing-extensions,
}:

buildPythonPackage rec {
  pname = "jinjanator_plugins";
  version = "26.2.0";
  format = "pyproject";

  src = fetchPypi {
    inherit pname version;
    sha256 = "dbe3ef0f731e92d9e1649e30940fe33973fc3cd795bc6c27efbc64447e9ff221";
  };

  nativeBuildInputs = [
    hatchling
    hatch-fancy-pypi-readme
    hatch-vcs
  ];

  propagatedBuildInputs = [
    attrs
    pluggy
    typing-extensions
  ];

  meta = {
    homepage = "https://github.com/kpfleming/jinjanator-plugins";
    description = "API package for jinjanator plugins";
    longDescription = ''
      Package which provides the plugin API for the jinjanator tool.
    '';
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [
      abuibrahim
    ];
  };
}
