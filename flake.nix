{
  description = "Autogitter Git repository synchronization CLI";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      packages = forSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          autogitter = pkgs.callPackage ./package.nix { };
        in
        {
          inherit autogitter;
          default = autogitter;
        }
      );

      checks = forSystems (system: { inherit (self.packages.${system}) autogitter; });

      devShells = forSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              go
              go-task
              libX11
              git
              openssh
            ];
          };
        }
      );
    };
}
