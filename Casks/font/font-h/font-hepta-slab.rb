cask "font-hepta-slab" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/heptaslab/HeptaSlab%5Bwght%5D.ttf"
  name "Hepta Slab"
  desc "Geometric slab serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Hepta+Slab"

  font "HeptaSlab[wght].ttf"

  zap :not_required
end
