cask "font-noto-sans-arabic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansarabic/NotoSansArabic%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Arabic"
  desc "Sans serif typeface for Arabic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Arabic"

  font "NotoSansArabic[wdth,wght].ttf"

  zap :not_required
end
