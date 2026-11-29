cask "font-rubik-beastly" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikbeastly/RubikBeastly-Regular.ttf"
  name "Rubik Beastly"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Beastly"

  font "RubikBeastly-Regular.ttf"

  zap :not_required
end
