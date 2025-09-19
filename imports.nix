(
  {
    config,
    lib,
    dynamicOptionName,
    ...
  }:
  let
    cfg = config."${dynamicOptionName}";
  in
  {
    options."${dynamicOptionName}" = {
      enable = lib.mkEnableOption "${dynamicOptionName}";
      value = lib.mkOption {
        type = lib.types.str;
        description = "RTFM";
        default = "${dynamicOptionName}";
      };
    };

    config = lib.mkIf cfg.enable {
      "${dynamicOptionName}".value = "qux";
    };
  }
)
