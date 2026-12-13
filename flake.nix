{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    inputs:
    inputs.flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = inputs.nixpkgs.legacyPackages.${system};
        pythonEnv = pkgs.python3.withPackages (ps: [
          ps.requests
          ps.lxml
        ]);
      in
      {
        devShells.default = pkgs.mkShell { nativeBuildInputs = [ pythonEnv ]; };
        formatter = pkgs.nixfmt-rfc-style;
      }
    );
}
