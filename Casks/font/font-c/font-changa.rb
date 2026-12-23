cask "font-changa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/changa/Changa%5Bwght%5D.ttf"
  name "Changa"
  desc "Squarish sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Changa"

  font "Changa[wght].ttf"

  zap :not_required
end
