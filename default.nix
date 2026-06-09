{ ... }:
let
  sources = import ./npins;
  pkgs = import sources.nixpkgs { };
  kaiju-src = sources.kaiju-src;
in
rec {
  shells = {
    default = pkgs.mkShell {
      packages = [
        pkgs.npins
        pkgs.just
      ];

      # unsure on this
      shellHook = ''
        export VULKAN_SDK=${pkgs.vulkan-validation-layers}/share/vulkan
        export VK_LAYER_PATH=${pkgs.vulkan-validation-layers}/share/vulkan/explicit_layer.d
        export LD_LIBRARY_PATH=${pkgs.vulkan-loader}/lib:$LD_LIBRARY_PATH
      '';
    };
  };
  package = rec {
    default = pkgs.callPackage ./packages/kaiju.nix { inherit soloud kaiju-src;  };
    soloud = pkgs.callPackage ./packages/soloud.nix { };
  };
  default = shells.default;
}
