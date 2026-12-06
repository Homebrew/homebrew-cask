cask "font-kalnia" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kalnia/Kalnia%5Bwdth%2Cwght%5D.ttf"
  name "Kalnia"
  desc "Didone serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Kalnia"

  font "Kalnia[wdth,wght].ttf"

  zap :not_required
end
