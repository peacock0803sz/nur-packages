{ lib, buildGo127Module, fetchFromGitHub }:
let
  version = "0.9.1";
in
buildGo127Module {
  pname = "langsmith-cli";
  inherit version;

  src = fetchFromGitHub {
    owner = "langchain-ai";
    repo = "langsmith-cli";
    tag = "v${version}";
    hash = "sha256-iQ6sl3SHyhxi3+lccRVtiZoFugf6qmA6ODvEFVN6R1A=";
  };

  vendorHash = "sha256-ID8MUD5oH60YrrJ0QY+M8O3ra5HRZNAhyrCIIpr+5GE=";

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
