cask "font-lexend-peta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lexendpeta/LexendPeta%5Bwght%5D.ttf"
  name "Lexend Peta"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Lexend+Peta"

  font "LexendPeta[wght].ttf"

  zap :not_required
end
