cask "font-caveat" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/caveat/Caveat%5Bwght%5D.ttf"
  name "Caveat"
  desc "Informal script typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Caveat"

  font "Caveat[wght].ttf"

  zap :not_required
end
