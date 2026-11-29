cask "font-noto-sans-balinese" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansbalinese/NotoSansBalinese%5Bwght%5D.ttf"
  name "Noto Sans Balinese"
  desc "Sans serif typeface for Balinese"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Balinese"

  font "NotoSansBalinese[wght].ttf"

  zap :not_required
end
