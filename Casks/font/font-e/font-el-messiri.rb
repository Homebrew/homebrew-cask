cask "font-el-messiri" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/elmessiri/ElMessiri%5Bwght%5D.ttf"
  name "El Messiri"
  desc "Glyphic sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/El+Messiri"

  font "ElMessiri[wght].ttf"

  zap :not_required
end
