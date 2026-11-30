cask "font-kalnia-glaze" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kalniaglaze/KalniaGlaze%5Bwdth%2Cwght%5D.ttf"
  name "Kalnia Glaze"
  desc "Inline display typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Kalnia+Glaze"

  font "KalniaGlaze[wdth,wght].ttf"

  zap :not_required
end
