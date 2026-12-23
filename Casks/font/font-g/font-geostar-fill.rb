cask "font-geostar-fill" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/geostarfill/GeostarFill-Regular.ttf"
  name "Geostar Fill"
  desc "Display typeface by Joe Prince"
  homepage "https://fonts.google.com/specimen/Geostar+Fill"

  font "GeostarFill-Regular.ttf"

  zap :not_required
end
