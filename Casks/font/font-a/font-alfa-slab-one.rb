cask "font-alfa-slab-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/alfaslabone/AlfaSlabOne-Regular.ttf"
  name "Alfa Slab One"
  desc "Fat-face serif display typeface by JM Solé"
  homepage "https://fonts.google.com/specimen/Alfa+Slab+One"

  font "AlfaSlabOne-Regular.ttf"

  zap :not_required
end
