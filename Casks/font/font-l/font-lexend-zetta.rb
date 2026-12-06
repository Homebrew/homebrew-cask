cask "font-lexend-zetta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lexendzetta/LexendZetta%5Bwght%5D.ttf"
  name "Lexend Zetta"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Lexend+Zetta"

  font "LexendZetta[wght].ttf"

  zap :not_required
end
