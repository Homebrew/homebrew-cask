cask "font-noto-sans-jp" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansjp/NotoSansJP%5Bwght%5D.ttf"
  name "Noto Sans JP"
  desc "Sans serif typeface for Japanese"
  homepage "https://fonts.google.com/specimen/Noto+Sans+JP"

  font "NotoSansJP[wght].ttf"

  zap :not_required
end
