{ config, pkgs, ... }:

{

# Using grub as bootloader

boot.loader.grub.enable = true;
boot.loader.grub.efiSupport = true;
boot.loader.grub.devices = [ "nodev" ]; # nodev just means there is no device just find my fat partition and install there
boot.loader.efi.canTouchEfiVariables = true;




# Partitions for a standard UEFI system

fileSystems."/boot" = {
    device = "/dev/sda1";
    fsType = "vfat";
};

fileSystems."/" = {
    device = "/dev/sda2";
    fsType = "ext4"; 
};

# Define basic variables like time, language, keyboard layout, sudo etc.

time.timeZone = "America/Chicago"; # cst/cdt
i18n.defaultLocale = "en_US.UTF-8";
security.sudo.enable = true;
console.keyMap = "us";


# Define Users

users.users.cohen = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.bash;
};

networking.hostName = "snowflake";

# Packages

environment.systemPackages = [
    pkgs.neovim
    pkgs.git
    # "pkgs.xterm" # x11 terminal
    pkgs.open-vm-tools
];
documentation.man.enable = true;
documentation.nixos.enable = true;

# Sound

services.pulseaudio.enable = false;
security.rtkit.enable = true;
services.pipewire = {
  enable = true;
  alsa.enable = true;
  pulse.enable = true;
};

# Fonts

fonts.packages = with pkgs; [
    dejavu_fonts
    liberation_ttf
];

# Terminal, GUI stuff

programs.bash.enableCompletion = true;

services.xserver.enable = false; # make it just a TTD for now
# services.xserver.layout = "us";

# VM Specific stuff

# added a package (pkgs.open-vm-tools) to packages

# Nix flakes

nix.settings.experimental-features = ["nix-command" "flakes"];

}
