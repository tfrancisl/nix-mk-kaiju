{ go,
vulkan-headers,
vulkan-loader,
vulkan-tools,
vulkan-validation-layers,
libx11,
libxrandr,
libxcursor,
lib,
soloud,
buildGoModule }:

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
    soloud
  ];

  src = ../kaiju/src;

  vendorHash = "sha256-DE2K/FjcWaPlpRIQvP97sn3lraCOwzEzQ0U9OpPjPzg=";

  meta = with lib; {
    description = "";
    homepage = "";
    license = licenses.mit;
    maintainers = [];
  };
}
