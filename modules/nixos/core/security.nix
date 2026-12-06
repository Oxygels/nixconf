{ lib, ... }:
let
  blacklistedModules = [
    "ksmbd" # SMB kernel module
    "uvcvideo" # USB webcam
    "gspca_main" # legacy USB webcam
  ];
in
{
  boot.kernelParams = [ "module_blacklist=${lib.concatStringsSep "," blacklistedModules}" ];

  # rtkit defaults to a 200ms RTTIME budget; EasyEffects gets SIGKILLed when
  # its realtime audio thread exceeds it during stream resets. See the
  # matching module.rt.args in modules/home/gui/default.nix.
  security.rtkit.args = [ "--rttime-usec-max=2000000" ];
}
