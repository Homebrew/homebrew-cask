cask "font-m-plus-code-latin" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mpluscodelatin/MPLUSCodeLatin%5Bwdth%2Cwght%5D.ttf"
  name "M PLUS Code Latin"
  desc "Sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/M+PLUS+Code+Latin"

  font "MPLUSCodeLatin[wdth,wght].ttf"

  zap :not_required
end
