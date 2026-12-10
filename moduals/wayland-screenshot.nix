{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "wayland-screenshot.sh";

      runtimeInputs = [
        pkgs.grim
        pkgs.slurp
        pkgs.swappy
      ];

      text = ''
        save_path="$HOME/Pictures/Screenshots"
        filename="$(date +'%Y.%m.%d-%a-%R:%S.grimshot.png')"

        mkdir -p "$save_path"
        case "''${1:-}" in
        	-s)
        		grim -g "$(slurp)" - | swappy -f - -o "$save_path/$filename"
        		;;
        	-f)
        		grim - | swappy -f - -o "$save_path/$filename"
        		;;
        	*)
        		grim "$save_path/$filename"
        		;;
        esac
      '';
    })
  ];
}
