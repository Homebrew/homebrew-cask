cask "font-grand-hotel" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/grandhotel/GrandHotel-Regular.ttf"
  name "Grand Hotel"
  desc "Upright script typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Grand+Hotel"

  font "GrandHotel-Regular.ttf"

  zap :not_required
end
