cask "font-m-plus-1" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mplus1/MPLUS1%5Bwght%5D.ttf"
  name "M PLUS 1"
  desc "Humanist sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/M+PLUS+1"

  font "MPLUS1[wght].ttf"

  zap :not_required
end
