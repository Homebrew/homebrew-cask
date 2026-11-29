cask "font-rubik-dirt" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikdirt/RubikDirt-Regular.ttf"
  name "Rubik Dirt"
  desc "Wood type-inspired display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Dirt"

  font "RubikDirt-Regular.ttf"

  zap :not_required
end
