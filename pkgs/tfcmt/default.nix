{ lib, buildGo127Module, fetchFromGitHub }:
let
  version = "4.14.21";
in
buildGo127Module {
  pname = "tfcmt";
  inherit version;

  src = fetchFromGitHub {
    owner = "suzuki-shunsuke";
    repo = "tfcmt";
    tag = "v${version}";
    hash = "sha256-EaF8ZNw7ZxKXyM9X0pC7CT9KLIYFYsvVlodoTtAqCec=";
  };

  vendorHash = "sha256-qxJdlqKzqAgGpID7bAeM0vl1IY/735/Rx/ri/rP/XFA=";
  ldflags = [ "-s" "-w" "-X=main.version=v${version}" ];

  meta = {
    description = "tfcmt enhances mercari/tfnotify in many ways, including Terraform >= v0.15 support and advanced formatting options";
    homepage = "https://suzuki-shunsuke.github.io/tfcmt/";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
    mainProgram = "tfcmt";
  };
}
