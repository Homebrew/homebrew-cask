cask "font-anek-tamil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/anektamil/AnekTamil%5Bwdth%2Cwght%5D.ttf"
  name "Anek Tamil"
  desc "Humanist sans serif typeface for Tamil and Latin"
  homepage "https://fonts.google.com/specimen/Anek+Tamil"

  font "AnekTamil[wdth,wght].ttf"

  zap :not_required
end
