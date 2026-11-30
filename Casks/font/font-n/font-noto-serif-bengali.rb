cask "font-noto-serif-bengali" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifbengali/NotoSerifBengali%5Bwdth%2Cwght%5D.ttf"
  name "Noto Serif Bengali"
  desc "Serif typeface for Bengali"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Bengali"

  font "NotoSerifBengali[wdth,wght].ttf"

  zap :not_required
end
