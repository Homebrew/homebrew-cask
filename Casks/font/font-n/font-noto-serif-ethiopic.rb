cask "font-noto-serif-ethiopic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifethiopic/NotoSerifEthiopic%5Bwdth%2Cwght%5D.ttf"
  name "Noto Serif Ethiopic"
  desc "Serif typeface for Ethiopic"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Ethiopic"

  font "NotoSerifEthiopic[wdth,wght].ttf"

  zap :not_required
end
