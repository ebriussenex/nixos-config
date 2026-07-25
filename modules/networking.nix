{ ... }:

{
  networking = {
    hostName = "zkh";
    nftables.enable = true;
    networkmanager = {
      enable = true;
      #      wifi.backend = "iwd";
    };
    #   wireless.iwd = {
    #     enable = true;
    #     settings = {
    #       General.EnableNetworkConfiguration = false;
    #     };
    #   };
  };

  networking.wg-quick.interfaces = {
    lat0 = {
      configFile = "/etc/wireguard/lat0.conf";
      autostart = true;
    };
  };

  systemd.services."wg-quick-lat0".unitConfig = {
    ConditionPathExists = "!/sys/class/net/lat0";
  };
}
