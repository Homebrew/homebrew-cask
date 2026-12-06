cask "font-noto-sans-bengali-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansbengaliui/NotoSansBengaliUI%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Bengali UI"
  desc "Sans serif interface typeface for Bengali"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Bengali+UI"

  font "NotoSansBengaliUI[wdth,wght].ttf"

  zap :not_required
end
