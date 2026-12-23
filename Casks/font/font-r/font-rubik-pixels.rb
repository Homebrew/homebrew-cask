cask "font-rubik-pixels" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikpixels/RubikPixels-Regular.ttf"
  name "Rubik Pixels"
  desc "Pixel typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Pixels"

  font "RubikPixels-Regular.ttf"

  zap :not_required
end
