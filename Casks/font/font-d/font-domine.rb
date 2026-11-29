cask "font-domine" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/domine/Domine%5Bwght%5D.ttf"
  name "Domine"
  desc "Modern-face serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Domine"

  font "Domine[wght].ttf"

  zap :not_required
end
