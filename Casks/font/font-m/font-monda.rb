cask "font-monda" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/monda/Monda%5Bwght%5D.ttf"
  name "Monda"
  desc "Squarish sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Monda"

  font "Monda[wght].ttf"

  zap :not_required
end
