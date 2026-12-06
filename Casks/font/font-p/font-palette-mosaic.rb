cask "font-palette-mosaic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/palettemosaic/PaletteMosaic-Regular.ttf"
  name "Palette Mosaic"
  desc "Distressed display typeface for Japanese kana and Latin"
  homepage "https://fonts.google.com/specimen/Palette+Mosaic"

  font "PaletteMosaic-Regular.ttf"

  zap :not_required
end
