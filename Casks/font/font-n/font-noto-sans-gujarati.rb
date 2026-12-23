cask "font-noto-sans-gujarati" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansgujarati/NotoSansGujarati%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Gujarati"
  desc "Sans serif typeface for Gujarati"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Gujarati"

  font "NotoSansGujarati[wdth,wght].ttf"

  zap :not_required
end
