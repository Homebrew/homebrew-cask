cask "font-baloo-tamma-2" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/balootamma2/BalooTamma2%5Bwght%5D.ttf"
  name "Baloo Tamma 2"
  desc "Rounded sans serif display typeface for Kannada and Latin"
  homepage "https://fonts.google.com/specimen/Baloo+Tamma+2"

  font "BalooTamma2[wght].ttf"

  zap :not_required
end
