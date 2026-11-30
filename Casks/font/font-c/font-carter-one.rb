cask "font-carter-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/carterone/CarterOne.ttf"
  name "Carter One"
  desc "Humanist sans serif display typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Carter+One"

  font "CarterOne.ttf"

  zap :not_required
end
