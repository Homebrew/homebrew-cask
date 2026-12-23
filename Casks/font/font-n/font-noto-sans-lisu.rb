cask "font-noto-sans-lisu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanslisu/NotoSansLisu%5Bwght%5D.ttf"
  name "Noto Sans Lisu"
  desc "Sans serif typeface for Lisu"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Lisu"

  font "NotoSansLisu[wght].ttf"

  zap :not_required
end
