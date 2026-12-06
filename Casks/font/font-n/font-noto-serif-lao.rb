cask "font-noto-serif-lao" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoseriflao/NotoSerifLao%5Bwdth%2Cwght%5D.ttf"
  name "Noto Serif Lao"
  desc "Serif typeface for Lao"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Lao"

  font "NotoSerifLao[wdth,wght].ttf"

  zap :not_required
end
