cask "font-roboto-flex" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/robotoflex/RobotoFlex%5BGRAD%2Copsz%2Cslnt%2Cwdth%2Cwght%5D.ttf"
  name "Roboto Flex"
  desc "Neo-grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Roboto+Flex"

  font "RobotoFlex[GRAD,opsz,slnt,wdth,wght].ttf"

  zap :not_required
end
