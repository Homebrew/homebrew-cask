cask "font-lemonada" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lemonada/Lemonada%5Bwght%5D.ttf"
  name "Lemonada"
  desc "Brush script display typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Lemonada"

  font "Lemonada[wght].ttf"

  zap :not_required
end
