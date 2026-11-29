cask "font-poiret-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/poiretone/PoiretOne-Regular.ttf"
  name "Poiret One"
  desc "Geometric sans serif display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Poiret+One"

  font "PoiretOne-Regular.ttf"

  zap :not_required
end
