cask "font-rubik-moonrocks" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikmoonrocks/RubikMoonrocks-Regular.ttf"
  name "Rubik Moonrocks"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Moonrocks"

  font "RubikMoonrocks-Regular.ttf"

  zap :not_required
end
