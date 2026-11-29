cask "font-cairo-play" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cairoplay/CairoPlay%5Bslnt%2Cwght%5D.ttf"
  name "Cairo Play"
  desc "Squarish sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Cairo+Play"

  font "CairoPlay[slnt,wght].ttf"

  zap :not_required
end
