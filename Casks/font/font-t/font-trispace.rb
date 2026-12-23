cask "font-trispace" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/trispace/Trispace%5Bwdth%2Cwght%5D.ttf"
  name "Trispace"
  desc "Humanist sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Trispace"

  font "Trispace[wdth,wght].ttf"

  zap :not_required
end
