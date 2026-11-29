cask "font-rubik-doodle-shadow" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikdoodleshadow/RubikDoodleShadow-Regular.ttf"
  name "Rubik Doodle Shadow"
  desc "Shaded display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Doodle+Shadow"

  font "RubikDoodleShadow-Regular.ttf"

  zap :not_required
end
