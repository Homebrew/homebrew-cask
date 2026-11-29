cask "font-anek-bangla" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/anekbangla/AnekBangla%5Bwdth%2Cwght%5D.ttf"
  name "Anek Bangla"
  desc "Humanist sans serif typeface for Bengali and Latin"
  homepage "https://fonts.google.com/specimen/Anek+Bangla"

  font "AnekBangla[wdth,wght].ttf"

  zap :not_required
end
