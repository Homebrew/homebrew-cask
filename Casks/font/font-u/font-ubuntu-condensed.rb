cask "font-ubuntu-condensed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ufl/ubuntucondensed/UbuntuCondensed-Regular.ttf"
  name "Ubuntu Condensed"
  desc "Condensed neo-grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Ubuntu+Condensed"

  font "UbuntuCondensed-Regular.ttf"

  zap :not_required
end
