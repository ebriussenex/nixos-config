{ pkgs }: {
  maelstrom = import ./maelstrom.nix { inherit pkgs; };
}
