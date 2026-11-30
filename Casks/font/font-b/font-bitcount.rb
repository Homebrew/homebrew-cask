cask "font-bitcount" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bitcount/Bitcount%5BCRSV%2CELSH%2CELXP%2Cslnt%2Cwght%5D.ttf"
  name "Bitcount"
  desc "Dot-matrix display typeface"
  homepage "https://fonts.google.com/specimen/Bitcount"

  font "Bitcount[CRSV,ELSH,ELXP,slnt,wght].ttf"

  zap :not_required
end
