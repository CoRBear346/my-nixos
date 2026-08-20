{ config, pkgs, ... }:

{

# Using grub as bootloader

boot.loader.grub.enable = true;
boot.loader.grub.efiSupport = true;
boot.loader.grub.devices = [ "nodev" ]; # nodev just means there is no device just find my fat partition and install there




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
    pkgs.nvim # neovim
    pkgs.git # git
    # "pkgs.xterm" # x11 terminal
];
documentation.man.enable = true;
documentation.nixos.enable = true;

# Sound

sound.enable = true;
hardware.pulseaudio.enable = true;

# Fonts

fonts.packages = with pkgs; [
    dejavu.fonts
    liberation.ttf
];

# Terminal, GUI stuff

programs.bash.enableCompletion = true;

services.xserver.enable = false; # make it just a TTD for now
# services.xserver.layout = "us";

# VM Specific stuff

services.vmwareGuest.enable = true;

# Nix flakes

nix.settings.experimental-features = ["nix-command" "flakes"];

}
