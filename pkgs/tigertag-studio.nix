{ lib, appimageTools, fetchurl }:

let
  pname = "tigertag-studio";
  version = "2.59.2";

  src = fetchurl {
    url = "https://github.com/TigerTag-Project/TigerTag-Studio-Manager/releases/download/v${version}/Tiger-Studio-Manager-${version}.AppImage";
    hash = "sha256-CqtWbOGewfYZQr/9kP+dpSr7eT2FYyYdXTj7IzCheA4=";
  };

  contents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

    extraInstallCommands = ''
    install -Dm444 ${contents}/tigertag-inventory.desktop \
      $out/share/applications/tigertag-studio.desktop
    install -Dm444 ${contents}/usr/share/icons/hicolor/1024x1024/apps/tigertag-inventory.png \
      $out/share/pixmaps/tigertag-inventory.png

    substituteInPlace $out/share/applications/tigertag-studio.desktop \
      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=tigertag-studio --no-sandbox %U'
  '';

  meta = {
    description = "Desktop printer + filament manager for the TigerTag NFC standard";
    homepage = "https://github.com/TigerTag-Project/TigerTag-Studio-Manager";
    license = lib.licenses.mit;
    mainProgram = "tigertag-studio";
    platforms = [ "x86_64-linux" ];
  };
}
