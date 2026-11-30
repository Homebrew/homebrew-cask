cask "font-anek-gujarati" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/anekgujarati/AnekGujarati%5Bwdth%2Cwght%5D.ttf"
  name "Anek Gujarati"
  desc "Humanist sans serif typeface for Gujarati and Latin"
  homepage "https://fonts.google.com/specimen/Anek+Gujarati"

  font "AnekGujarati[wdth,wght].ttf"

  zap :not_required
end
