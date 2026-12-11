cask "font-roboto-flex" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/refs/heads/main/ofl/robotoflex/RobotoFlex%5BGRAD,opsz,slnt,wdth,wght%5D.ttf"
  name "Roboto Flex"
  desc "Neo-grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Roboto+Flex"

  font "RobotoFlex[GRAD,XOPQ,XTRA,YOPQ,YTAS,YTDE,YTFI,YTLC,YTUC,opsz,slnt,wdth,wght].ttf"

  zap :not_required
end
