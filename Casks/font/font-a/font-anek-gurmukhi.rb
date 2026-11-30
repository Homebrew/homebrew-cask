cask "font-anek-gurmukhi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/anekgurmukhi/AnekGurmukhi%5Bwdth%2Cwght%5D.ttf"
  name "Anek Gurmukhi"
  desc "Humanist sans serif typeface for Gurmukhi and Latin"
  homepage "https://fonts.google.com/specimen/Anek+Gurmukhi"

  font "AnekGurmukhi[wdth,wght].ttf"

  zap :not_required
end
