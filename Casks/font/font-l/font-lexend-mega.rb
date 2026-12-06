cask "font-lexend-mega" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lexendmega/LexendMega%5Bwght%5D.ttf"
  name "Lexend Mega"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Lexend+Mega"

  font "LexendMega[wght].ttf"

  zap :not_required
end
