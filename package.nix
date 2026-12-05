{
  lib,
  appimageTools,
  fetchurl,
  makeDesktopItem,
}:

let
  pname = "hiddify";
  version = "5.9.15";

  src = fetchurl {
    url = "https://github.com/hiddify/hiddify-app/releases/download/v${version}/Hiddify-Linux-x64.AppImage";

    hash = "sha256-B+ZWXoR5pnicpkVpJKkc6IbnFn+Dhk8LogvDKOm25Ms=";
  };

  appimageContents = appimageTools.extractType2 {
    inherit pname version src;
  };

  desktopItem = makeDesktopItem {
    name = pname;
    desktopName = "Hiddify";
    comment = "Proxy client";
    exec = pname;
    icon = pname;
    categories = [
      "Network"
    ];
    terminal = false;
  };

in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    mv $out/bin/${pname}-${version} $out/bin/${pname}

    install -Dm644 \
      ${desktopItem}/share/applications/${pname}.desktop \
      $out/share/applications/${pname}.desktop

    install -Dm644 \
      ${appimageContents}/hiddify.png \
      $out/share/icons/hicolor/256x256/apps/${pname}.png
  '';

  meta = {
    description = "Multi-platform proxy client";
    homepage = "https://github.com/hiddify/hiddify-app";
    license = lib.licenses.gpl3Plus;
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
