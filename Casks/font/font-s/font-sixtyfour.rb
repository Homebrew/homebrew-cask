cask "font-sixtyfour" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sixtyfour/Sixtyfour%5BBLED%2CSCAN%5D.ttf"
  name "Sixtyfour"
  desc "Pixel typeface based on the Commodore 64 character set"
  homepage "https://fonts.google.com/specimen/Sixtyfour"

  font "Sixtyfour[BLED,SCAN].ttf"

  zap :not_required
end
