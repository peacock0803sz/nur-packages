{ lib, buildGo126Module, fetchFromGitHub }:
let
  version = "0.7.0";
in
buildGo126Module {
  pname = "langsmith-cli";
  inherit version;

  src = fetchFromGitHub {
    owner = "langchain-ai";
    repo = "langsmith-cli";
    tag = "v${version}";
    hash = "sha256-K4bM78nkuuxpOwPy6vXQ5aW1mrGLI1BV73p8yzbyKFY=";
  };

  vendorHash = "sha256-SnvdyBYqBybRkO/nWjpbT1XCZdtFIJ4952WjJXglQWU=";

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
