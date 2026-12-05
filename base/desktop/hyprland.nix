{ pkgs, ... }:
{
  services.desktopManager.plasma6.enable = true;

  services.xserver.xkb = {
    layout = "pl";
    variant = ",qwerty";
    options = "grp:alt_shift_toggle";
  };

  hjem.users.bober = {
    packages = with pkgs; [
      kitty
      kdePackages.spectacle
      kdePackages.kate
    ];
  };
}
