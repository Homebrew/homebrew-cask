cask "font-noto-sans-oriya" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansoriya/NotoSansOriya%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Oriya"
  desc "Sans serif typeface for Odia"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Oriya"

  font "NotoSansOriya[wdth,wght].ttf"

  zap :not_required
end
