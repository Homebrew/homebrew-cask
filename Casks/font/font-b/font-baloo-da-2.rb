cask "font-baloo-da-2" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/balooda2/BalooDa2%5Bwght%5D.ttf"
  name "Baloo Da 2"
  desc "Rounded sans serif display typeface for Bengali and Latin"
  homepage "https://fonts.google.com/specimen/Baloo+Da+2"

  font "BalooDa2[wght].ttf"

  zap :not_required
end
