cask "font-noto-serif-sinhala" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifsinhala/NotoSerifSinhala%5Bwdth%2Cwght%5D.ttf"
  name "Noto Serif Sinhala"
  desc "Serif typeface for Sinhala"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Sinhala"

  font "NotoSerifSinhala[wdth,wght].ttf"

  zap :not_required
end
