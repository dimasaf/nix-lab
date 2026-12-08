{
  description = "Backend development lab";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs =
    { self, nixpkgs }:

    let
      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "x86_64-linux"
      ];

      forAllSystems = nixpkgs.lib.genAttrs systems;
      evaluated = nixpkgs.lib.evalModules {
        modules = [
          ./modules/options.nix
          ./modules/base.nix
          ./modules/server.nix
        ];
      };
    in
    {
      devShells = forAllSystems (
        system:

        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              jdk21
              maven
              git
              jq
              curl
              ripgrep
            ];

            shellHook = ''
              echo "Backend Lab — Java 21"
            '';
          };
        }
      );
      lab = evaluated.config;
    };
}
