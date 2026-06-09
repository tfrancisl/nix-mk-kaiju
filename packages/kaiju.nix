{
  go,
  vulkan-headers,
  vulkan-loader,
  vulkan-tools,
  vulkan-validation-layers,
  libx11,
  libxrandr,
  libxcursor,
  lib,
  alsa-lib,
  soloud,
  kaiju-src,
  buildGoModule,
}:

buildGoModule {
  pname = "kaiju";
  version = "";

  enableParallelBuilding = true;
  strictDeps = true;

  # Fixes vulkan failures in checkPhase
  VULKAN_SDK = "${vulkan-validation-layers}/share/vulkan";
  VK_LAYER_PATH = "${vulkan-validation-layers}/share/vulkan/explicit_layer.d";
  LD_LIBRARY_PATH = "${vulkan-loader}/lib:$LD_LIBRARY_PATH";

  nativeBuildInputs = [
    go
  ];

  buildInputs = [
    vulkan-headers
    vulkan-loader
    vulkan-tools
    vulkan-validation-layers
    libx11
    libxrandr
    libxcursor
    alsa-lib
    soloud
  ];

  src = kaiju-src + "/src";

  doCheck = false;
  tags = [

  ];
  excludedPackages = [
    "platform/steam" # requires some vendored public directory ?
  ];

  vendorHash = "sha256-DE2K/FjcWaPlpRIQvP97sn3lraCOwzEzQ0U9OpPjPzg=";

  meta = {
    description = "";
    homepage = "";
    license = lib.licenses.mit;
    maintainers = [ ];
  };
}
