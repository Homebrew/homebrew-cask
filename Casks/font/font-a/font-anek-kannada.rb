cask "font-anek-kannada" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/anekkannada/AnekKannada%5Bwdth%2Cwght%5D.ttf"
  name "Anek Kannada"
  desc "Humanist sans serif typeface for Kannada and Latin"
  homepage "https://fonts.google.com/specimen/Anek+Kannada"

  font "AnekKannada[wdth,wght].ttf"

  zap :not_required
end
