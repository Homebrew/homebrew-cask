cask "font-manrope" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/manrope/Manrope%5Bwght%5D.ttf"
  name "Manrope"
  desc "Neo-grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Manrope"

  font "Manrope[wght].ttf"

  zap :not_required
end
