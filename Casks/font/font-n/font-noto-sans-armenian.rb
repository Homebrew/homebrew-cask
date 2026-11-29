cask "font-noto-sans-armenian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansarmenian/NotoSansArmenian%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Armenian"
  desc "Sans serif typeface for Armenian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Armenian"

  font "NotoSansArmenian[wdth,wght].ttf"

  zap :not_required
end
