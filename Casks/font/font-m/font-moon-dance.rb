cask "font-moon-dance" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/moondance/MoonDance-Regular.ttf"
  name "Moon Dance"
  desc "Calligraphic typeface with plain and flourished letterforms"
  homepage "https://fonts.google.com/specimen/Moon+Dance"

  font "MoonDance-Regular.ttf"

  zap :not_required
end
