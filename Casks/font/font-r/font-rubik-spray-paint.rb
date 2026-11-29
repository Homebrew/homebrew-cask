cask "font-rubik-spray-paint" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikspraypaint/RubikSprayPaint-Regular.ttf"
  name "Rubik Spray Paint"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Spray+Paint"

  font "RubikSprayPaint-Regular.ttf"

  zap :not_required
end
