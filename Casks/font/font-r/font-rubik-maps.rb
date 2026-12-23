cask "font-rubik-maps" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikmaps/RubikMaps-Regular.ttf"
  name "Rubik Maps"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Maps"

  font "RubikMaps-Regular.ttf"

  zap :not_required
end
