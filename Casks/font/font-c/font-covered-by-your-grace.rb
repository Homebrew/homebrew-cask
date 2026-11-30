cask "font-covered-by-your-grace" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/coveredbyyourgrace/CoveredByYourGrace.ttf"
  name "Covered By Your Grace"
  desc "Brush script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Covered+By+Your+Grace"

  font "CoveredByYourGrace.ttf"

  zap :not_required
end
