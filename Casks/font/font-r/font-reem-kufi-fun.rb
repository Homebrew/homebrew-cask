cask "font-reem-kufi-fun" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/reemkufifun/ReemKufiFun%5Bwght%5D.ttf"
  name "Reem Kufi Fun"
  desc "Geometric sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Reem+Kufi+Fun"

  font "ReemKufiFun[wght].ttf"

  zap :not_required
end
