{ lib, ... }:

{
  options.server = {
    enabled = lib.mkEnableOption "Backend server";
    host = lib.mkOption {
      type = lib.types.str;
      default = "localhost";
    };
    port = lib.mkOption {
      type = lib.types.int;
      default = 8080;
    };
    packages = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
    };
  };
}
