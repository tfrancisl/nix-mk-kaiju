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
  buildGoModule,
}:

buildGoModule {
  pname = "kaiju";
  version = "";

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

  src = ../kaiju/src;
  excludedPackages = [
    "platform/steam" # requires some vendored public directory ?
  ];

  vendorHash = "sha256-DE2K/FjcWaPlpRIQvP97sn3lraCOwzEzQ0U9OpPjPzg=";

  meta = with lib; {
    description = "";
    homepage = "";
    license = licenses.mit;
    maintainers = [ ];
  };
}
