cask "font-tiktok-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tiktoksans/TikTokSans%5Bopsz%2Cslnt%2Cwdth%2Cwght%5D.ttf"
  name "TikTok Sans"
  desc "Grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/TikTok+Sans"

  font "TikTokSans[opsz,slnt,wdth,wght].ttf"

  zap :not_required
end
