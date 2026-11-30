cask "font-mada" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mada/Mada%5Bwght%5D.ttf"
  name "Mada"
  desc "Humanist sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Mada"

  font "Mada[wght].ttf"

  zap :not_required
end
