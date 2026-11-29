cask "font-noto-naskh-arabic-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notonaskharabicui/NotoNaskhArabicUI%5Bwght%5D.ttf"
  name "Noto Naskh Arabic UI"
  desc "Arabic Naskh typeface adapted for interface text"
  homepage "https://fonts.google.com/specimen/Noto+Naskh+Arabic+UI"

  font "NotoNaskhArabicUI[wght].ttf"

  zap :not_required
end
