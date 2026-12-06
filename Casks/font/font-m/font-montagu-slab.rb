cask "font-montagu-slab" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/montaguslab/MontaguSlab%5Bopsz%2Cwght%5D.ttf"
  name "Montagu Slab"
  desc "Clarendon-style slab serif typeface with variable weight and optical size"
  homepage "https://fonts.google.com/specimen/Montagu+Slab"

  font "MontaguSlab[opsz,wght].ttf"

  zap :not_required
end
