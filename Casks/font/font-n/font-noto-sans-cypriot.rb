cask "font-noto-sans-cypriot" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanscypriot/NotoSansCypriot-Regular.ttf"
  name "Noto Sans Cypriot"
  desc "Sans serif typeface for Cypriot"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Cypriot"

  font "NotoSansCypriot-Regular.ttf"

  zap :not_required
end
