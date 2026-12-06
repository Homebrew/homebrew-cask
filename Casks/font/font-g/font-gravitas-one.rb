cask "font-gravitas-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gravitasone/GravitasOne.ttf"
  name "Gravitas One"
  desc "Wood type-inspired display typeface by Riccardo De Franceschi"
  homepage "https://fonts.google.com/specimen/Gravitas+One"

  font "GravitasOne.ttf"

  zap :not_required
end
