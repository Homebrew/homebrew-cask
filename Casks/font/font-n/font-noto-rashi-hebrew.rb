cask "font-noto-rashi-hebrew" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notorashihebrew/NotoRashiHebrew%5Bwght%5D.ttf"
  name "Noto Rashi Hebrew"
  desc "Hebrew typeface for setting text in Rashi script"
  homepage "https://fonts.google.com/specimen/Noto+Rashi+Hebrew"

  font "NotoRashiHebrew[wght].ttf"

  zap :not_required
end
