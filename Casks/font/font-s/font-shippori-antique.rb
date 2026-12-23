cask "font-shippori-antique" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/shipporiantique/ShipporiAntique-Regular.ttf"
  name "Shippori Antique"
  desc "Grotesque sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Shippori+Antique"

  font "ShipporiAntique-Regular.ttf"

  zap :not_required
end
