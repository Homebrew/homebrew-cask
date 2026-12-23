cask "font-stint-ultra-condensed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/stintultracondensed/StintUltraCondensed-Regular.ttf"
  name "Stint Ultra Condensed"
  desc "Condensed geometric slab serif typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Stint+Ultra+Condensed"

  font "StintUltraCondensed-Regular.ttf"

  zap :not_required
end
