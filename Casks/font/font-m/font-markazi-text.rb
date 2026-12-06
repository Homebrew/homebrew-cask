cask "font-markazi-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/markazitext/MarkaziText%5Bwght%5D.ttf"
  name "Markazi Text"
  desc "Serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Markazi+Text"

  font "MarkaziText[wght].ttf"

  zap :not_required
end
