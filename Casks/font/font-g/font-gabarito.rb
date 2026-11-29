cask "font-gabarito" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gabarito/Gabarito%5Bwght%5D.ttf"
  name "Gabarito"
  desc "Geometric sans serif display typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Gabarito"

  font "Gabarito[wght].ttf"

  zap :not_required
end
