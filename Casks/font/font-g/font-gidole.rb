cask "font-gidole" do
  version :latest
  sha256 :no_check

  url "https://github.com/gidole/Gidole-Typefaces/raw/master/gidole.zip"
  name "Gidole"
  desc "Humanist sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://gidole.github.io/"

  font "GidoleFont/Gidole-Regular.ttf"
  font "GidoleFont/Gidolinya-Regular.otf"

  zap :not_required
end
