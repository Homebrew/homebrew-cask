cask "font-biorhyme" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/biorhyme/BioRhyme%5Bwdth%2Cwght%5D.ttf"
  name "BioRhyme"
  desc "Humanist slab serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/BioRhyme"

  font "BioRhyme[wdth,wght].ttf"

  zap :not_required
end
