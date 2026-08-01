# Networking

Networking module of nixos configuration;

## Domain split tunneling

Uses `dnsmasq`, `nftables` to split wg and non-wg traffic with white list of non-wg domains;

### WG `.conf`

- Should not contain custom `DNS` property;
- Should contain `Table = Off`:
    - Ip rules for wg is built with `./wg-up.sh` and deleted with `./wg-down.sh`

### bypass domains

Bypass domains are in `./bypass-domains.txt`

### Browser dns cache

To work properly dns cache for domain should be cleared from browser cache. For brave: `brave://net-internals/#dns`;
