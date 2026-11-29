cask "font-great-vibes" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/greatvibes/GreatVibes-Regular.ttf"
  name "Great Vibes"
  desc "Formal script typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Great+Vibes"

  font "GreatVibes-Regular.ttf"

  zap :not_required
end
