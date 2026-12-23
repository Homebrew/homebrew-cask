cask "font-jura" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jura/Jura%5Bwght%5D.ttf"
  name "Jura"
  desc "Squarish sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Jura"

  font "Jura[wght].ttf"

  zap :not_required
end
