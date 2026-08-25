{ pkgs, ... }:

{
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    wireplumber.enable = true;
  };
  environment.systemPackages = with pkgs; [
    pavucontrol
    pamixer
    pulseaudio
    bluez
    bluez-tools
  ];
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
