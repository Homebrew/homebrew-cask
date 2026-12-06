cask "font-rubik-80s-fade" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubik80sfade/Rubik80sFade-Regular.ttf"
  name "Rubik 80s Fade"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+80s+Fade"

  font "Rubik80sFade-Regular.ttf"

  zap :not_required
end
