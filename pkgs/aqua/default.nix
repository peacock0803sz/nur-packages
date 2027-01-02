{ lib, buildGo127Module, fetchFromGitHub }:
let
  version = "2.66.7";
in
buildGo127Module {
  pname = "aqua";
  inherit version;

  src = fetchFromGitHub {
    owner = "aquaproj";
    repo = "aqua";
    tag = "v${version}";
    hash = "sha256-Hxta9IbbJM23fcelMJjfZZEVUE1vrNkJHO/97W2A3O8=";
  };

  vendorHash = "sha256-vfcn159sLGj8AqcR29sk9fMuDftw0Tubfu1FsaXcS1Y=";
  subPackages = [ "cmd/aqua" ];
  ldflags = [ "-s" "-w" "-X=main.version=${version}" ];

  meta = {
    description = "Declarative CLI Version manager written in Go. Support Lazy Install, Registry, and continuous update by Renovate";
    homepage = "https://aquaproj.github.io/";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
    mainProgram = "aqua";
  };
}
