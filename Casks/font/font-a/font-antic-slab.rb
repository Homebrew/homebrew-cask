cask "font-antic-slab" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/anticslab/AnticSlab-Regular.ttf"
  name "Antic Slab"
  desc "Geometric slab serif typeface by Santiago Orozco"
  homepage "https://fonts.google.com/specimen/Antic+Slab"

  font "AnticSlab-Regular.ttf"

  zap :not_required
end
