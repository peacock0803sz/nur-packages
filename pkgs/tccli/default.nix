{ lib, python3Packages, fetchFromGitHub }:
let
  version = "3.1.224.1";
  # Not in nixpkgs; kept private to tccli and bumped by hand.
  cos-python-sdk-v5 = python3Packages.callPackage ./cos-python-sdk-v5.nix { };
in
python3Packages.buildPythonApplication {
  pname = "tccli";
  inherit version;
  pyproject = true;

  src = fetchFromGitHub {
    owner = "TencentCloud";
    repo = "tencentcloud-cli";
    tag = version;
    hash = "sha256-FqL8C5Q3l4TI3G6HqJH5pf67GhHT11BvR8BW74FrHIc=";
  };

  build-system = [ python3Packages.hatchling ];

  dependencies = (with python3Packages; [
    jmespath
    six
    tencentcloud-sdk-python
  ]) ++ [ cos-python-sdk-v5 ];

  # tccli often requires a newer SDK than nixpkgs ships yet.
  pythonRelaxDeps = [ "tencentcloud-sdk-python" ];

  doCheck = false;
  pythonImportsCheck = [ "tccli" ];

  meta = {
    description = "Tencent Cloud API 3.0 Command Line Interface";
    homepage = "https://github.com/TencentCloud/tencentcloud-cli";
    license = lib.licenses.asl20;
    platforms = lib.platforms.all;
    mainProgram = "tccli";
  };
}
