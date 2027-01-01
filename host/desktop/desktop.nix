{
  pkgs,
  config,
  ...
}:
{
  environment.systemPackages = [ pkgs.nautilus ];

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${config.programs.niri.package}/bin/niri-session";
        user = "nandesh";
      };
    };
  };
  services.gvfs.enable = true;
  services.tumbler.enable = true;
}
