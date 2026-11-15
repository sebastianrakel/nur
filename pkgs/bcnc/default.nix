{
  lib,
  pkgs,
}:
with pkgs.python3Packages;
let
  python = pkgs.python3.override {
    packageOverrides = self: super: {
      # Not packaged in nixpkgs yet; version matches setup.py
      shxparser = super.buildPythonPackage rec {
        pname = "shxparser";
        version = "0.0.2";
        format = "setuptools";
        src = super.fetchPypi {
          inherit pname version;
          hash = "sha256-hUHkvOYodoIsk/OVnn9pCe8b+DUmkbNDus2qqbkv8nA=";
        };
        pythonImportsCheck = [ "shxparser" ];
      };
    };
  };
in
buildPythonPackage {
  pname = "bCNC";
  version = "0.9.17-pre";

  src = pkgs.fetchFromGitHub {
    owner = "vlachoudis";
    repo = "bCNC";
    rev = "master";
    sha256 = "sha256-CL0+5+8wjjUVCxDDlsafAnHR5LwQocfCEBBPiT27jZQ=";
  };

  pyproject = true;
  build-system = [
    setuptools
    wheel
  ];
  propagatedBuildInputs = [
    (python.withPackages (ps: [
      ps.tkinter
      ps.numpy
      ps.svgelements
      ps.pyserial
      ps.pillow
      ps.opencv4
      ps.shxparser
      ps.tkinter-gl
      ps.pyopengl
      ps.pyglm
      ps.opencv-python
    ]))
  ];

  meta = with lib; {
    mainProgram = "bcnc";
    description = "Swiss army knife for all your CNC/g-code needs";
    homepage = "https://github.com/vlachoudis/bCNC";
    license = licenses.gpl2Only;
  };
}
