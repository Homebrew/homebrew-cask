cask "font-eczar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/eczar/Eczar%5Bwght%5D.ttf"
  name "Eczar"
  desc "Old-style serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Eczar"

  font "Eczar[wght].ttf"

  zap :not_required
end
