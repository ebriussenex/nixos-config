{
  lib,
  pkgs,
  ...
}:
let
  bypassDomains = lib.filter (line: line != "" && !lib.hasPrefix "#" line) (
    lib.splitString "\n" (builtins.readFile ./bypass-domains.txt)
  );
  nftsetLines = lib.concatMap (d: [
    "/${d}/4#inet#bypass_table#bypass_v4"
    "/${d}/6#inet#bypass_table#bypass_v6"
  ]) bypassDomains;
  wgUp = pkgs.writeShellApplication {
    name = "wg-up";
    runtimeInputs = [
      pkgs.iproute2
      pkgs.wireguard-tools
      pkgs.gawk
      pkgs.gnugrep
    ];
    text = builtins.readFile ./wg-up.sh;
  };
  wgDown = pkgs.writeShellApplication {
    name = "wg-down";
    runtimeInputs = [
      pkgs.iproute2
      pkgs.wireguard-tools
      pkgs.gawk
      pkgs.gnugrep
    ];
    text = builtins.readFile ./wg-down.sh;
  };
  bypassSync = pkgs.writeShellApplication {
    name = "bypass-sync";
    runtimeInputs = [
      pkgs.iproute2
      pkgs.nftables
      pkgs.gawk
      pkgs.gnugrep
      pkgs.wireguard-tools
      pkgs.coreutils
      pkgs.systemd
      pkgs.gnused
    ];
    text = builtins.readFile ./bypass-sync.sh;
  };
  updateBypassRoutes = pkgs.writeShellApplication {
    name = "update-bypass-routes";
    runtimeInputs = [
      pkgs.iproute2
      pkgs.wireguard-tools
      pkgs.gawk
      pkgs.systemd
    ];
    text = builtins.readFile ./update-bypass-routes.sh;

  };
  mkWgSplitTunnel = name: {
    networking.wg-quick.interfaces.${name} = {
      configFile = "/etc/wireguard/${name}.conf";
      autostart = true;
    };

    systemd.services."wg-quick-${name}" = {
      serviceConfig.ExecStartPost = "${wgUp}/bin/wg-up ${name}";
      preStop = "${wgDown}/bin/wg-down ${name}";
    };
  };
in
{
  imports = [
    (mkWgSplitTunnel "latx")
  ];

  networking = {
    hostName = "zkh";
    nftables.enable = true;
    resolvconf.enable = false;
    networkmanager = {
      enable = true;
      dns = "none";
      #      wifi.backend = "iwd";
    };
    #   wireless.iwd = {
    #     enable = true;
    #     settings = {
    #       General.EnableNetworkConfiguration = false;
    #     };
    #   };
  };

  # static resolv.conf
  environment.etc."resolv.conf".text = ''
    nameserver 127.0.0.1
  '';

  services.dnsmasq = {
    enable = true;
    resolveLocalQueries = false;
    settings = {
      listen-address = "127.0.0.1";
      bind-interfaces = true;
      no-resolv = true;
      cache-size = 1000;
      server = [
        "1.1.1.1"
        "1.0.0.1"
      ];
      nftset = nftsetLines;
    };
  };

  networking.nftables.ruleset = ''
    table inet bypass_table {
      set bypass_v4 {
        type ipv4_addr
        flags dynamic, timeout
        timeout 1h
      }
      set bypass_v6 {
        type ipv6_addr
        flags dynamic, timeout
        timeout 1h
      }
    }
  '';
  # bypass route sync on timer with systemd
  systemd.services.bypass-sync = {
    description = "Sync bypass domain IPs to main routing table";
    after = [
      "network-online.target"
      "dnsmasq.service"
    ];
    wants = [ "network-online.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${bypassSync}/bin/bypass-sync";
    };
  };

  systemd.timers.bypass-sync = {
    description = "Periodically sync bypass routes";
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnBootSec = "30s";
      OnUnitActiveSec = "30s";
    };
  };

  networking.networkmanager.dispatcherScripts = [
    {
      type = "basic";
      source = "${updateBypassRoutes}/bin/update-bypass-routes";
    }
  ];

  environment.etc."iproute2/rt_tables".text = ''
    255 local
    254 main
    253 default
    0   unspec
    51820 wireguard
  '';
}
