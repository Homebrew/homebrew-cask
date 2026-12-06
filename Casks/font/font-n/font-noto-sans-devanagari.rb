cask "font-noto-sans-devanagari" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansdevanagari/NotoSansDevanagari%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Devanagari"
  desc "Sans serif typeface for Devanagari"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Devanagari"

  font "NotoSansDevanagari[wdth,wght].ttf"

  zap :not_required
end
