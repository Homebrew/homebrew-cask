cask "font-goudy-bookletter-1911" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/goudybookletter1911/GoudyBookletter1911.ttf"
  name "Goudy Bookletter 1911"
  desc "Old-style serif typeface by Barry Schwartz"
  homepage "https://fonts.google.com/specimen/Goudy+Bookletter+1911"

  font "GoudyBookletter1911.ttf"

  zap :not_required
end
