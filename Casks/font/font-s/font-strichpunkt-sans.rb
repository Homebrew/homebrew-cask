cask "font-strichpunkt-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/strichpunktsans/StrichpunktSans%5Bwdth%2Cwght%5D.ttf"
  name "Strichpunkt Sans"
  desc "Grotesque sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Strichpunkt+Sans"

  font "StrichpunktSans[wdth,wght].ttf"

  zap :not_required
end
