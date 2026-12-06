cask "font-noto-sans-khmer-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanskhmerui/NotoSansKhmerUI%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Khmer UI"
  desc "Sans serif interface typeface for Khmer"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Khmer+UI"

  font "NotoSansKhmerUI[wdth,wght].ttf"

  zap :not_required
end
