cask "font-noto-sans-hk" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanshk/NotoSansHK%5Bwght%5D.ttf"
  name "Noto Sans HK"
  desc "Sans serif typeface for Hong Kong Chinese"
  homepage "https://fonts.google.com/specimen/Noto+Sans+HK"

  font "NotoSansHK[wght].ttf"

  zap :not_required
end
