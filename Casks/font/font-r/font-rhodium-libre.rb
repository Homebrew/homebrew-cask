cask "font-rhodium-libre" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rhodiumlibre/RhodiumLibre-Regular.ttf"
  name "Rhodium Libre"
  desc "Serif typeface by James Puckett"
  homepage "https://fonts.google.com/specimen/Rhodium+Libre"

  font "RhodiumLibre-Regular.ttf"

  zap :not_required
end
