cask "font-nixie-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nixieone/NixieOne-Regular.ttf"
  name "Nixie One"
  desc "Humanist slab serif display typeface by Jovanny Lemonad"
  homepage "https://fonts.google.com/specimen/Nixie+One"

  font "NixieOne-Regular.ttf"

  zap :not_required
end
