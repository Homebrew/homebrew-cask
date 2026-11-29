cask "font-arbutus-slab" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/arbutusslab/ArbutusSlab-Regular.ttf"
  name "Arbutus Slab"
  desc "Clarendon-style slab serif typeface by Karolina Lach"
  homepage "https://fonts.google.com/specimen/Arbutus+Slab"

  font "ArbutusSlab-Regular.ttf"

  zap :not_required
end
