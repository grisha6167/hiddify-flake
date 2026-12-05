{
  lib,
  appimageTools,
  fetchurl,
  makeDesktopItem,
  pkgs,
  ...
}:

let
  pname = "hiddify";
  version = "5.9.15";

  src = fetchurl {
    url = "https://github.com/hiddify/hiddify-app/releases/download/v${version}/Hiddify-Linux-x64.AppImage";

    hash = "sha256-B+ZWXoR5pnicpkVpJKkc6IbnFn+Dhk8LogvDKOm25Ms=";
  };

  appimageContents = appimageTools.extract {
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

  extraPkgs =
    pkgs: with pkgs; [
      libGL
      mesa
      libX11
      libXcursor
      libXi
      libXrandr
      libXrender
      libXtst
      libxcb
      gtk3
      glib
      cairo
      pango
      atk
      gdk-pixbuf
      libayatana-appindicator
      dbus
      nss
      nspr
      cups
      alsa-lib
      libepoxy
      zstd
    ];

  extraInstallCommands = ''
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
