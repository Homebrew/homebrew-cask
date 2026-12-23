cask "font-pixelify-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pixelifysans/PixelifySans%5Bwght%5D.ttf"
  name "Pixelify Sans"
  desc "Pixel typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Pixelify+Sans"

  font "PixelifySans[wght].ttf"

  zap :not_required
end
