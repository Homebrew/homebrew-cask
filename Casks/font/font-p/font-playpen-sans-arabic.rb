cask "font-playpen-sans-arabic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playpensansarabic/PlaypenSansArabic%5Bwght%5D.ttf"
  name "Playpen Sans Arabic"
  desc "Informal script typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Playpen+Sans+Arabic"

  font "PlaypenSansArabic[wght].ttf"

  zap :not_required
end
