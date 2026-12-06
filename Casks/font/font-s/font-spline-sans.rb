cask "font-spline-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/splinesans/SplineSans%5Bwght%5D.ttf"
  name "Spline Sans"
  desc "Neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Spline+Sans"

  font "SplineSans[wght].ttf"

  zap :not_required
end
