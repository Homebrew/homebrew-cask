cask "font-cairo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cairo/Cairo%5Bslnt%2Cwght%5D.ttf"
  name "Cairo"
  desc "Squarish sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Cairo"

  font "Cairo[slnt,wght].ttf"

  zap :not_required
end
