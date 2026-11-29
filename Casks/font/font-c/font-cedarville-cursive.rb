cask "font-cedarville-cursive" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cedarvillecursive/Cedarville-Cursive.ttf"
  name "Cedarville Cursive"
  desc "Informal script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Cedarville+Cursive"

  font "Cedarville-Cursive.ttf"

  zap :not_required
end
