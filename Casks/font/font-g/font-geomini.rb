cask "font-geomini" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/geomini/Geomini%5Bwght%5D.ttf"
  name "Geomini"
  desc "Sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Geomini"

  font "Geomini[wght].ttf"

  zap :not_required
end
