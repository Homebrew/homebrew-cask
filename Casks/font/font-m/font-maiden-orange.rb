cask "font-maiden-orange" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/maidenorange/MaidenOrange-Regular.ttf"
  name "Maiden Orange"
  desc "Slab serif typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Maiden+Orange"

  font "MaidenOrange-Regular.ttf"

  zap :not_required
end
