cask "font-overpass-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/overpassmono/OverpassMono%5Bwght%5D.ttf"
  name "Overpass Mono"
  desc "Monospaced typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Overpass+Mono"

  font "OverpassMono[wght].ttf"

  zap :not_required
end
