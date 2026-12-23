cask "font-comme" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/comme/Comme%5Bwght%5D.ttf"
  name "Comme"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Comme"

  font "Comme[wght].ttf"

  zap :not_required
end
