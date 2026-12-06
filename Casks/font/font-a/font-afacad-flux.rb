cask "font-afacad-flux" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/afacadflux/AfacadFlux%5Bslnt%2Cwght%5D.ttf"
  name "Afacad Flux"
  desc "Geometric sans serif typeface with variable weight and slant"
  homepage "https://fonts.google.com/specimen/Afacad+Flux"

  font "AfacadFlux[slnt,wght].ttf"

  zap :not_required
end
