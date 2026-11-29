cask "font-roboto-slab" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/robotoslab/RobotoSlab%5Bwght%5D.ttf"
  name "Roboto Slab"
  desc "Geometric slab serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Roboto+Slab"

  font "RobotoSlab[wght].ttf"

  zap :not_required
end
