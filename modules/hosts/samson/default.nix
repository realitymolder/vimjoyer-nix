{ self, inputs, ... }:
{

  flake.nixosConfigurations.samson = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.samsonConfig
    ];
  };

}
