cask "font-lexend-exa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lexendexa/LexendExa%5Bwght%5D.ttf"
  name "Lexend Exa"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Lexend+Exa"

  font "LexendExa[wght].ttf"

  zap :not_required
end
