# configuration.nix(5) man page
# https://search.nixos.org/options, NixOS manual (`nixos-help`).

{
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./modules
  ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  console = {
    font = "Lat2-Terminus16";
    useXkbConfig = true;
  };

  time.timeZone = "Europe/Moscow";
  system.stateVersion = "26.05";
  nixpkgs.config.allowUnfree = true;

  programs.firefox.enable = true;
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
      openssl
      curl
      icu
      libxml2
      glib
      llvmPackages.libllvm
    ];
  };

  sops.defaultSopsFile = ./secrets/secrets.yaml;
  sops.age.keyFile = "/home/zkh/.config/sops/age/keys.txt";

  sops.secrets.github_token = { };
  sops.secrets.git_id = { };

}
