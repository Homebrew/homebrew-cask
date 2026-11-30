cask "font-lexend-deca" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lexenddeca/LexendDeca%5Bwght%5D.ttf"
  name "Lexend Deca"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Lexend+Deca"

  font "LexendDeca[wght].ttf"

  zap :not_required
end
