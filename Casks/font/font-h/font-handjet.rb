cask "font-handjet" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/handjet/Handjet%5BELGR%2CELSH%2Cwght%5D.ttf"
  name "Handjet"
  desc "Pixel typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Handjet"

  font "Handjet[ELGR,ELSH,wght].ttf"

  zap :not_required
end
