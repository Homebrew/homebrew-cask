cask "font-noto-sans-kr" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanskr/NotoSansKR%5Bwght%5D.ttf"
  name "Noto Sans KR"
  desc "Sans serif typeface for Korean"
  homepage "https://fonts.google.com/specimen/Noto+Sans+KR"

  font "NotoSansKR[wght].ttf"

  zap :not_required
end
