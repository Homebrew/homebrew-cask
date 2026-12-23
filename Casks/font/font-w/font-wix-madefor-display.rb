cask "font-wix-madefor-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/wixmadefordisplay/WixMadeforDisplay%5Bwght%5D.ttf"
  name "Wix Madefor Display"
  desc "Geometric sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Wix+Madefor+Display"

  font "WixMadeforDisplay[wght].ttf"

  zap :not_required
end
