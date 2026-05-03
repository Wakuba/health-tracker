  {
    description = "Health Tracker dev environment";

    inputs = {
      nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
      flake-utils.url = "github:numtide/flake-utils";
    };

    outputs = { self, nixpkgs, flake-utils }:
      flake-utils.lib.eachDefaultSystem (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in {
          devShells.default = pkgs.mkShell {
            packages = [
              pkgs.nodejs_22
              pkgs.corepack
              pkgs.git
            ];

            shellHook = ''
              echo "🏋️  Health Tracker dev env ready"
              echo "Node: $(node --version)"
              corepack enable pnpm 2>/dev/null || true
            '';
          };
        });
  }
