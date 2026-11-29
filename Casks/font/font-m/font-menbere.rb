cask "font-menbere" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/menbere/Menbere%5Bwght%5D.ttf"
  name "Menbere"
  desc "Humanist sans serif typeface for Ethiopic and Latin"
  homepage "https://fonts.google.com/specimen/Menbere"

  font "Menbere[wght].ttf"

  zap :not_required
end
