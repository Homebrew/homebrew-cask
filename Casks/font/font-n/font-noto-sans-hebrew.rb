cask "font-noto-sans-hebrew" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanshebrew/NotoSansHebrew%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Hebrew"
  desc "Sans serif typeface for Hebrew"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Hebrew"

  font "NotoSansHebrew[wdth,wght].ttf"

  zap :not_required
end
