cask "font-hanuman" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hanuman/Hanuman%5Bwght%5D.ttf"
  name "Hanuman"
  desc "Humanist slab serif typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Hanuman"

  font "Hanuman[wght].ttf"

  zap :not_required
end
