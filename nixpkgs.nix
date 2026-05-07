let 
  # pin from 260115
  branch = "nixos-25.11";
  commit = "2c3e5ec5df46d3aeee2a1da0bfedd74e21f4bf3a";
  sha256 = "sha256:056dyyrzwspr1cp4h4j4q25agpisilg8ijmjlg3dl2ln9qncj5f8";
in
fetchTarball { 
  name = "nixos-25.11-${commit}";
  url = "https://github.com/NixOS/nixpkgs/archive/${commit}.tar.gz";
  inherit sha256;
}


