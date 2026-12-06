cask "font-rubik-wet-paint" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikwetpaint/RubikWetPaint-Regular.ttf"
  name "Rubik Wet Paint"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Wet+Paint"

  font "RubikWetPaint-Regular.ttf"

  zap :not_required
end
