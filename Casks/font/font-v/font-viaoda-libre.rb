cask "font-viaoda-libre" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/viaodalibre/ViaodaLibre-Regular.ttf"
  name "Viaoda Libre"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Viaoda+Libre"

  font "ViaodaLibre-Regular.ttf"

  zap :not_required
end
