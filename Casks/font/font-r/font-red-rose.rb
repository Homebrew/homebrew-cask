cask "font-red-rose" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/redrose/RedRose%5Bwght%5D.ttf"
  name "Red Rose"
  desc "Glyphic sans serif display typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Red+Rose"

  font "RedRose[wght].ttf"

  zap :not_required
end
