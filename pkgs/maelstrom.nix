{ pkgs }:

pkgs.stdenv.mkDerivation rec {
  pname = "maelstrom";
  version = "0.2.3";

  src = pkgs.fetchurl {
    url = "https://github.com/jepsen-io/maelstrom/releases/download/v${version}/maelstrom.tar.bz2";
    hash = "1hkczlbgps3sl4mh6hk49jimp6wmks8hki0bqijxsqfbf0hcakwq";
  };

  nativeBuildInputs = [ pkgs.makeWrapper ];

  installPhase = ''
    	  runHook preInstall

          mkdir -p $out/share/maelstrom $out/bin
          cp -r . $out/share/maelstrom/

          makeWrapper ${pkgs.jdk21}/bin/java $out/bin/maelstrom \
            --add-flags "-jar $out/share/maelstrom/lib/maelstrom.jar" \
            --prefix PATH : ${
              pkgs.lib.makeBinPath [
                pkgs.graphviz
                pkgs.gnuplot
              ]
            }

          runHook postInstall
  '';

  meta = {
    description = "A workbench for writing and verifying distributed systems";
    homepage = "https://github.com/jepsen-io/maelstrom";
    license = pkgs.lib.licenses.epl10;
  };
}
