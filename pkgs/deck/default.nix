{ lib, buildGo126Module, fetchFromGitHub }:
# https://github.com/k1LoW/deck
let
  version = "1.24.8";
  pname = "deck";
in
buildGo126Module {
  inherit pname version;

  src = fetchFromGitHub {
    owner = "k1LoW";
    repo = pname;
    tag = "v${version}";
    hash = "sha256-+Can20NWswq+GvK4WDM57j8apJVwM3pZ1msNZHjSb4k=";
  };

  vendorHash = "sha256-uHEKvaGAt/WWSMT9oU1CYcNx2Z5/i75OyNNPua01qF0=";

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
