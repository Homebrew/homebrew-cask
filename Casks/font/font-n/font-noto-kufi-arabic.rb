cask "font-noto-kufi-arabic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notokufiarabic/NotoKufiArabic%5Bwght%5D.ttf"
  name "Noto Kufi Arabic"
  desc "Arabic typeface with angular Kufic letterforms"
  homepage "https://fonts.google.com/specimen/Noto+Kufi+Arabic"

  font "NotoKufiArabic[wght].ttf"

  zap :not_required
end
