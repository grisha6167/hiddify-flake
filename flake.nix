{
  description = "Hiddify AppImage wrapper";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs {
            inherit system;
          };

          hiddify = pkgs.callPackage ./package.nix {};
        in
        {
          inherit hiddify;
          default = hiddify;
        }
      );
    };
}
