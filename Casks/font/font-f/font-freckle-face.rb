cask "font-freckle-face" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/freckleface/FreckleFace-Regular.ttf"
  name "Freckle Face"
  desc "Distressed display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Freckle+Face"

  font "FreckleFace-Regular.ttf"

  zap :not_required
end
