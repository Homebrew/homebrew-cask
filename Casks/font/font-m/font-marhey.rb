cask "font-marhey" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/marhey/Marhey%5Bwght%5D.ttf"
  name "Marhey"
  desc "Brush script display typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Marhey"

  font "Marhey[wght].ttf"

  zap :not_required
end
