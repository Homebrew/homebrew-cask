cask "font-peralta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/peralta/Peralta-Regular.ttf"
  name "Peralta"
  desc "Slab serif typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Peralta"

  font "Peralta-Regular.ttf"

  zap :not_required
end
