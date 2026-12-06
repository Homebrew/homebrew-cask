cask "font-recursive" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/recursive/Recursive%5BCASL%2CCRSV%2CMONO%2Cslnt%2Cwght%5D.ttf"
  name "Recursive"
  desc "Humanist sans serif typeface with variable weight and slant"
  homepage "https://fonts.google.com/specimen/Recursive"

  font "Recursive[CASL,CRSV,MONO,slnt,wght].ttf"

  zap :not_required
end
