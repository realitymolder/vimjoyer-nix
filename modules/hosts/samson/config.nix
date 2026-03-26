{ self, inputs, ... }:
{

  flake.nixosModules.samsonConfig =
    { pkgs, lib, ... }:
    {
      imports = [
        self.nixosModules.samsonHardware
      ];

      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      environment.systemPackages = with pkgs; [
        firefox
        vim
      ];
    };

}
