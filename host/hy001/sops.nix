{
  pkgs,
  config,
  inputs,
  ...
}:
{
  imports = [
    inputs.sops-nix.nixosModules.sops
  ];

  environment.systemPackages = [ pkgs.sops ];

  environment.sessionVariables = {
    SOPS_AGE_KEY_FILE = "/var/lib/sops/keys.txt";
  };

  sops = {
    age.keyFile = "/var/lib/sops/keys.txt";
    defaultSopsFile = ../../secrets/hy001.yaml;

    secrets = {
      foldingathome = {
      };

      "strongswan/server_key" = {
        mode = "0600";
      };

      "strongswan/ipsec_secrets" = {
        mode = "0600";
      };
    };

    templates."foldingathome" = {
      content = ''
        <config>
          <account-token v="${config.sops.placeholder.foldingathome}"/>
        </config>'';
      path = "/var/lib/foldingathome/config.xml";
      owner = config.systemd.services.foldingathome.serviceConfig.User;
    };
  };
}
