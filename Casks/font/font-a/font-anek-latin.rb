cask "font-anek-latin" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/aneklatin/AnekLatin%5Bwdth%2Cwght%5D.ttf"
  name "Anek Latin"
  desc "Humanist sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Anek+Latin"

  font "AnekLatin[wdth,wght].ttf"

  zap :not_required
end
