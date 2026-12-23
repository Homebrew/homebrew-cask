cask "font-matangi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/matangi/Matangi%5Bwght%5D.ttf"
  name "Matangi"
  desc "Sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Matangi"

  font "Matangi[wght].ttf"

  zap :not_required
end
