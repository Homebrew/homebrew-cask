cask "font-rubik-glitch" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikglitch/RubikGlitch-Regular.ttf"
  name "Rubik Glitch"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Glitch"

  font "RubikGlitch-Regular.ttf"

  zap :not_required
end
