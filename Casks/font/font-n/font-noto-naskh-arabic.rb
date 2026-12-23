cask "font-noto-naskh-arabic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notonaskharabic/NotoNaskhArabic%5Bwght%5D.ttf"
  name "Noto Naskh Arabic"
  desc "Arabic text typeface in the Naskh calligraphic style"
  homepage "https://fonts.google.com/specimen/Noto+Naskh+Arabic"

  font "NotoNaskhArabic[wght].ttf"

  zap :not_required
end
