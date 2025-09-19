let
  inputs = import ./inputs.nix { };
  nixpkgs = import inputs.nixpkgs { };

  dynamicOptionName = "foo";

  baseModules = [
    ({ "${dynamicOptionName}".enable = true; })
    ./imports.nix
  ];
in
{
  noSpecialArgs = nixpkgs.lib.evalModules {
    modules = baseModules ++ [
      ({ _module.args = { inherit dynamicOptionName; }; })
    ];
  };

  specialArgs = nixpkgs.lib.evalModules {
    specialArgs = { inherit dynamicOptionName; };
    modules = baseModules;
  };
}
