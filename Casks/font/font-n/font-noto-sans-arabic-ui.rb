cask "font-noto-sans-arabic-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansarabicui/NotoSansArabicUI%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Arabic UI"
  desc "Sans serif interface typeface for Arabic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Arabic+UI"

  font "NotoSansArabicUI[wdth,wght].ttf"

  zap :not_required
end
