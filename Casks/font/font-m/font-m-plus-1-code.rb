cask "font-m-plus-1-code" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mplus1code/MPLUS1Code%5Bwght%5D.ttf"
  name "M PLUS 1 Code"
  desc "Monospaced typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/M+PLUS+1+Code"

  font "MPLUS1Code[wght].ttf"

  zap :not_required
end
