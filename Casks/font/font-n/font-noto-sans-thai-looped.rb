cask "font-noto-sans-thai-looped" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansthailooped/NotoSansThaiLooped%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Thai Looped"
  desc "Thai sans serif typeface with traditional looped letterforms"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Thai+Looped"

  font "NotoSansThaiLooped[wdth,wght].ttf"

  zap :not_required
end
