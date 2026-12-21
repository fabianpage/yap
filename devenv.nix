{ pkgs, ... }:
{
  packages = [ pkgs.go_1_26 ];

  scripts.build-yap.exec = ''
    cd "$DEVENV_ROOT"
    mkdir -p "$HOME/.local/bin"
    CGO_ENABLED=0 go build -o "$HOME/.local/bin/yap" ./agent
  '';
}
