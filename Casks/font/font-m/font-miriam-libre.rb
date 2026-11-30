cask "font-miriam-libre" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/miriamlibre/MiriamLibre%5Bwght%5D.ttf"
  name "Miriam Libre"
  desc "Squarish sans serif typeface for Hebrew and Latin"
  homepage "https://fonts.google.com/specimen/Miriam+Libre"

  font "MiriamLibre[wght].ttf"

  zap :not_required
end
