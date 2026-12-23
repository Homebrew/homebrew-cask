cask "font-josefin-slab" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/josefinslab"
  name "Josefin Slab"
  desc "Geometric slab serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Josefin+Slab"

  font "JosefinSlab-Italic[wght].ttf"
  font "JosefinSlab[wght].ttf"

  zap :not_required
end
