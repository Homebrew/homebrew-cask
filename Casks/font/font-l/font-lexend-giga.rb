cask "font-lexend-giga" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lexendgiga/LexendGiga%5Bwght%5D.ttf"
  name "Lexend Giga"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Lexend+Giga"

  font "LexendGiga[wght].ttf"

  zap :not_required
end
