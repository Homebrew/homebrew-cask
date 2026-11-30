cask "font-noto-sans-bengali" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansbengali/NotoSansBengali%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Bengali"
  desc "Sans serif typeface for Bengali"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Bengali"

  font "NotoSansBengali[wdth,wght].ttf"

  zap :not_required
end
