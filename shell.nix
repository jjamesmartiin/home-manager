let
  nixpkgs = import ./nixpkgs.nix;
  pkgs = (import nixpkgs { }).pkgs; 

  # https://github.com/nix-community/home-manager
  home-manager-src = pkgs.fetchFromGitHub {
    owner = "nix-community";
    repo = "home-manager";

    # updating to 25.05
    rev = "82fb7dedaad83e5e279127a38ef410bcfac6d77c";
    hash = "sha256-MOU5YdVu4DVwuT5ztXgQpPuRRBjSjUGIdUzOQr9iQOY=";
  };


  # whisp-away
  # whisp-away-src = pkgs.fetchFromGitHub {
  #   owner = "madjinn";
  #   repo = "whisp-away";
  #   rev = "main";  # or a specific commit hash
  #   hash = "sha256-nL4A3iKmhUmORgVem3gGcGP8fwAzvV4PsgfjJgVw/TA=";   
  # };

  # We need to do this weird thing since otherwise the source link
  # somehow doesn't get picked up.
  # See https://github.com/ryantm/home-manager-template/issues/9
  # this is a derivation to depend on the source 
  src-ref-pkg = pkgs.stdenv.mkDerivation {
    name = "source-ref-pkg";
    dontUnpack = true;
    buildPhase = ''
      mkdir $out
      ln -s "${home-manager-src}" $out/src
    '';
  };

  # this is where the actual home-manager derivation is built and linked 
  # for some reason nixpkgs isn't working ...
  home-manager = pkgs.buildEnv {
    name = "home-manager";
    paths = [
      (import home-manager-src {inherit pkgs;}).home-manager
      src-ref-pkg
    ];
  };

in pkgs.mkShell rec {
  name = "home-manager-shell";

  buildInputs = with pkgs; [
    home-manager 
  ];
	
    #export NIX_PATH="nixpkgs=${nixpkgs}:home-manager=${home-manager}:whisp-away=${whisp-away-src}"
  shellHook = ''
    echo "${nixpkgs}"
    export NIX_PATH="nixpkgs=${nixpkgs}:home-manager=${home-manager}"
    export HOME_MANAGER_CONFIG="./home.nix" # this is relative to the current shell.nix path
  '';
}
