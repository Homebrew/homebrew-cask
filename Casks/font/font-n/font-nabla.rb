cask "font-nabla" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nabla/Nabla%5BEDPT%2CEHLT%5D.ttf"
  name "Nabla"
  desc "Colour display typeface with letterforms built from isometric blocks"
  homepage "https://fonts.google.com/specimen/Nabla"

  font "Nabla[EDPT,EHLT].ttf"

  zap :not_required
end
