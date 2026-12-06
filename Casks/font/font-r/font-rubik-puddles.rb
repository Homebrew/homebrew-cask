cask "font-rubik-puddles" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikpuddles/RubikPuddles-Regular.ttf"
  name "Rubik Puddles"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Puddles"

  font "RubikPuddles-Regular.ttf"

  zap :not_required
end
