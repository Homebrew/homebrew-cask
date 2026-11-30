cask "font-lexend-tera" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lexendtera/LexendTera%5Bwght%5D.ttf"
  name "Lexend Tera"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Lexend+Tera"

  font "LexendTera[wght].ttf"

  zap :not_required
end
