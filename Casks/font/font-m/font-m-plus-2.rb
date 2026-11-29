cask "font-m-plus-2" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mplus2/MPLUS2%5Bwght%5D.ttf"
  name "M PLUS 2"
  desc "Humanist sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/M+PLUS+2"

  font "MPLUS2[wght].ttf"

  zap :not_required
end
