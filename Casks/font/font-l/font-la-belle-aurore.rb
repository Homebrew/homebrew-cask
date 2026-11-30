cask "font-la-belle-aurore" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/labelleaurore/LaBelleAurore.ttf"
  name "La Belle Aurore"
  desc "Informal script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/La+Belle+Aurore"

  font "LaBelleAurore.ttf"

  zap :not_required
end
