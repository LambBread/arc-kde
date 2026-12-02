{
    inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    outputs =
        { self, nixpkgs }:
        let
            mkTheme =
                {
                    black_alt ? "#2c123a",
                    black ? "#412853",
                    m_magenta ? "#67407e",
                    magenta ? "#9768b6",
                    l_magenta ? "#bc9ed0",
                    l_white ? "#ece3d5",
                    white ? "#cfb793"
                }:


                nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (
                    system:
                    let
                        pkgs = nixpkgs.legacyPackages.${system};
                    in
                    pkgs.stdenv.mkDerivation {
                        pname = "arc-kde-fork";
                        version = "2026-12-01";
                        src = ./.;

                        buildPhase = ''
                            sed -i "s/#412853/${black}/g" ./Kvantum/ArcDark/ArcDark.kvconfig
                            sed -i "s/#2c123a/${black_alt}/g" ./Kvantum/ArcDark/ArcDark.kvconfig
                            sed -i "s/#9768b6/${magenta}/g" ./Kvantum/ArcDark/ArcDark.kvconfig
                            sed -i "s/#bc9ed0/${l_magenta}/g" ./Kvantum/ArcDark/ArcDark.kvconfig
                            sed -i "s/#ece3d5/${l_white}/g" ./Kvantum/ArcDark/ArcDark.kvconfig
                            sed -i "s/#cfb793/${white}/g" ./Kvantum/ArcDark/ArcDark.kvconfig
                            sed -i "s/#412853/${black}/g" ./Kvantum/ArcDark/ArcDark.svg
                            sed -i "s/#9768b6/${magenta}/g" ./Kvantum/ArcDark/ArcDark.svg
                            sed -i "s/#bc9ed0/${l_magenta}/g" ./Kvantum/ArcDark/ArcDark.svg
                            sed -i "s/#2c123a/${black_alt}/g" ./Kvantum/ArcDark/ArcDark.svg
                            sed -i "s/#462c56/${m_magenta}/g" ./Kvantum/ArcDark/ArcDark.svg
                        '';

                        installPhase = ''
                            make PREFIX=$out install
                        '';
                    }
                );

        in

        {
            lib.mkTheme = mkTheme;

            packages = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: {
                default = (mkTheme {}).${system};
            });
        };
}
