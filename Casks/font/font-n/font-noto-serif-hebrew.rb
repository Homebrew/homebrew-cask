cask "font-noto-serif-hebrew" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoserifhebrew/NotoSerifHebrew%5Bwdth%2Cwght%5D.ttf"
  name "Noto Serif Hebrew"
  desc "Serif typeface for Hebrew"
  homepage "https://fonts.google.com/specimen/Noto+Serif+Hebrew"

  font "NotoSerifHebrew[wdth,wght].ttf"

  zap :not_required
end
