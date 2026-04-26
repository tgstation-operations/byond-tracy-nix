{
  description = "Description for the project";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];
      perSystem = { config, self', inputs', pkgs, system, ... }: {
        # Per-system attributes can be defined here. The self' and inputs'
        # module parameters provide easy access to attributes of the same
        # system.

        # Equivalent to  inputs'.nixpkgs.legacyPackages.hello;
        packages.default = pkgs.multiStdenv.mkDerivation {
          name = "libprof";
          version = "1.1.1.1";
          src = pkgs.fetchFromGitHub {
            owner = "ParadiseSS13";
            repo = "byond-tracy";
            rev = "9eb3cdd60f56420b79e1199f077a2417de0a7695";
            hash = "sha256-WU8vAyc0nqPA1pepkr+aDnP90mHE+rd0JyRxuaa+f7Y=";
          };
          buildPhase = ''
            gcc -D_FILE_OFFSET_BITS=64 -std=c11 -m32 -shared -fPIC -Ofast -s -DNDEBUG prof.c -pthread -o libprof.so
          '';
          installPhase = ''
            mkdir -p $out/bin
            cp libprof.so $out/bin
          '';
        };
      };
    };
}
