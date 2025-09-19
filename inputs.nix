{
  system ? builtins.currentSystem,
}:
let
  nixpkgs = builtins.fetchTree {
    type = "tarball";
    url = "https://github.com/nixos/nixpkgs/archive/0a6eb473bfa2e188ac81984991277067873d1e8e.tar.gz";
    narHash = "sha256-y/nsVmjszIGg+uXVNAD45mijg8uVqsdmEc+i5uUnJdY=";
  };
in
{
  inherit nixpkgs;
}
