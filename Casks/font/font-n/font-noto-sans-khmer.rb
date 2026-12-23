cask "font-noto-sans-khmer" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanskhmer/NotoSansKhmer%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Khmer"
  desc "Sans serif typeface for Khmer"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Khmer"

  font "NotoSansKhmer[wdth,wght].ttf"

  zap :not_required
end
