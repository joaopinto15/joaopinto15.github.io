{
  description = "Dev environment for joaopinto15.github.io (Next.js portfolio)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            nodejs_22
            pnpm
          ];

          shellHook = ''
            echo "Node $(node --version) / pnpm $(pnpm --version)"
            echo "Run 'pnpm install' then 'pnpm dev' to start the site."
          '';
        };
      });
}
