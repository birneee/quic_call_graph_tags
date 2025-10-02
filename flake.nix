{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        patternsFile = ./patterns.yaml;
      in
      {
        packages = {
          quic_call_graph_tags = pkgs.runCommand "quic_call_graph_tags" { } ''
            mkdir -p $out/share/quic_call_graph_tags
            cp ${patternsFile} $out/share/quic_call_graph_tags/patterns.yaml
          '';
          default = self.packages.${system}.quic_call_graph_tags;
        };
      }
    );
}
