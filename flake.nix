{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
      };
      stdenv = pkgs.clangStdenv;
    in {
      packages.x86_64-linux.default = stdenv.mkDerivation {
        pname = "nesgame";
        version = "0-unstable";
        nativeBuildInputs = with pkgs; [
          cc65
          mesen
        ];
      };
    };
}