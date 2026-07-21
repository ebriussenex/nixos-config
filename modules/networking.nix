{ ... }:

{
  networking.hostName = "zkh";
  networking.networkmanager.enable = true;
  networking.nftables.enable = true;
  networking.wg-quick.interfaces = {
    lit0 = {
      configFile = "/etc/wireguard/lit0.conf";
      autostart = true;
    };
  };
}
