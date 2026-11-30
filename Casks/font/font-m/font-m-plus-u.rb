cask "font-m-plus-u" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mplusu/MPLUSU%5Bwght%5D.ttf"
  name "M PLUS U"
  desc "Humanist sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/M+PLUS+U"

  font "MPLUSU[wght].ttf"

  zap :not_required
end
