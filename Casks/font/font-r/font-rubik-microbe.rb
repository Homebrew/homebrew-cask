cask "font-rubik-microbe" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikmicrobe/RubikMicrobe-Regular.ttf"
  name "Rubik Microbe"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Microbe"

  font "RubikMicrobe-Regular.ttf"

  zap :not_required
end
