cask "font-noto-sans-lao" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanslao/NotoSansLao%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Lao"
  desc "Sans serif typeface for Lao"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Lao"

  font "NotoSansLao[wdth,wght].ttf"

  zap :not_required
end
