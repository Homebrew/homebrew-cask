cask "font-gloria-hallelujah" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gloriahallelujah/GloriaHallelujah.ttf"
  name "Gloria Hallelujah"
  desc "Informal script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Gloria+Hallelujah"

  font "GloriaHallelujah.ttf"

  zap :not_required
end
