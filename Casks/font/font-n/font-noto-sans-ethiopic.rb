cask "font-noto-sans-ethiopic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansethiopic/NotoSansEthiopic%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Ethiopic"
  desc "Sans serif typeface for Ethiopic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Ethiopic"

  font "NotoSansEthiopic[wdth,wght].ttf"

  zap :not_required
end
