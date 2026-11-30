cask "font-anek-malayalam" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/anekmalayalam/AnekMalayalam%5Bwdth%2Cwght%5D.ttf"
  name "Anek Malayalam"
  desc "Humanist sans serif typeface for Malayalam and Latin"
  homepage "https://fonts.google.com/specimen/Anek+Malayalam"

  font "AnekMalayalam[wdth,wght].ttf"

  zap :not_required
end
