cask "font-londrina-sketch" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/londrinasketch/LondrinaSketch-Regular.ttf"
  name "Londrina Sketch"
  desc "Distressed display typeface by Marcelo Magalhães"
  homepage "https://fonts.google.com/specimen/Londrina+Sketch"

  font "LondrinaSketch-Regular.ttf"

  zap :not_required
end
