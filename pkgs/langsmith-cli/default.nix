{ lib, buildGo126Module, fetchFromGitHub }:
let
  version = "0.7.3";
in
buildGo126Module {
  pname = "langsmith-cli";
  inherit version;

  src = fetchFromGitHub {
    owner = "langchain-ai";
    repo = "langsmith-cli";
    tag = "v${version}";
    hash = "sha256-dP5KN2VUqY4JJWJYG9Lac/vhW3RSJgKdnftyqZx53Cc=";
  };

  vendorHash = "sha256-ge6ihZ2tvxxN3pCzkHAJMzIHMypoOJhJsDXkTTWstWg=";

  subPackages = [ "cmd/langsmith" ];

  ldflags = [
    "-s"
    "-w"
    "-X=main.version=v${version}"
  ];
  doCheck = false;

  meta = {
    description = "A coding agent-first CLI for interacting with LangSmith";
    homepage = "https://github.com/langchain-ai/langsmith-cli";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
    mainProgram = "langsmith";
  };
}
