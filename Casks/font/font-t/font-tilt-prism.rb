cask "font-tilt-prism" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tiltprism/TiltPrism%5BXROT%2CYROT%5D.ttf"
  name "Tilt Prism"
  desc "Inline display typeface by Andy Clymer"
  homepage "https://fonts.google.com/specimen/Tilt+Prism"

  font "TiltPrism[XROT,YROT].ttf"

  zap :not_required
end
