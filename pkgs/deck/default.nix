{ lib, buildGo126Module, fetchFromGitHub }:
# https://github.com/k1LoW/deck
let
  version = "1.24.6";
  pname = "deck";
in
buildGo126Module {
  inherit pname version;

  src = fetchFromGitHub {
    owner = "k1LoW";
    repo = pname;
    tag = "v${version}";
    hash = "sha256-DwsFmzoB1b/48fXkoKtXxWjIeLbFdL5Y68yAAxXWMrg=";
  };

  vendorHash = "sha256-kQB6+WB3oGHev6kgDgVZsFEyI8EgurP9f4cGS3D5CoI=";

  ldflags = [
    "-s"
    "-w"
    "-X=github.com/k1LoW/${pname}/version/version.Version=v${version}"
  ];
  doCheck = false;

  meta = {
    description = "deck is a tool for creating deck using Markdown and Google Slides.";
    homepage = "https://github.com/k1LoW/deck";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
    mainProgram = "gwq";
  };
}
