cask "font-rubik-distressed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikdistressed/RubikDistressed-Regular.ttf"
  name "Rubik Distressed"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Distressed"

  font "RubikDistressed-Regular.ttf"

  zap :not_required
end
