{
  description = "mdBook dev shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs";

  outputs = { self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.x86_64-linux.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          mdbook
        ];
        shellHook = ''
          echo "Welcome to nixosbook.org"
        '';
      };
    };
}

