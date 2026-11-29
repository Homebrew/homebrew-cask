cask "font-frank-ruhl-libre" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/frankruhllibre/FrankRuhlLibre%5Bwght%5D.ttf"
  name "Frank Ruhl Libre"
  desc "Modern-face serif typeface for Hebrew and Latin"
  homepage "https://fonts.google.com/specimen/Frank+Ruhl+Libre"

  font "FrankRuhlLibre[wght].ttf"

  zap :not_required
end
