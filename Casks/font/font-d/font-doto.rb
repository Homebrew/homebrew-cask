cask "font-doto" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/doto/Doto%5BROND%2Cwght%5D.ttf"
  name "Doto"
  desc "Sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Doto"

  font "Doto[ROND,wght].ttf"

  zap :not_required
end
