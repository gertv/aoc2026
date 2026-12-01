{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = with pkgs; [
    beamPackages.elixir
    elixir-ls
    livebook
    inotify-tools
  ];

  # Enable persistent command history in iex
  ERL_AFLAGS = "-kernel shell_history enabled";
}
