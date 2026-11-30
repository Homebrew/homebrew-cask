cask "font-firjar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/firjar/Firjar%5Bwdth%2Cwght%5D.ttf"
  name "Firjar"
  desc "Sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Firjar"

  font "Firjar[wdth,wght].ttf"

  zap :not_required
end
