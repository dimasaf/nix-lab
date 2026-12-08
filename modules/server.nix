{ config, lib, ... }:

{
  config = lib.mkIf config.server.enabled {
    server.packages = [
      "jdk21"
      "maven"
    ];
  };

  # configured with mkIf so if server base enabled then package exist
  # config.server = {
  #   enabled = true;
  #   port = 3000;
  #   packages = [
  #     "jdk21"
  #     "maven"
  #   ];
  # };
}
