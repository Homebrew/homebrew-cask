cask "font-bitcount-grid-single" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bitcountgridsingle/BitcountGridSingle%5BCRSV%2CELSH%2CELXP%2Cslnt%2Cwght%5D.ttf"
  name "Bitcount Grid Single"
  desc "Grid-based pixel typeface with one-pixel stems"
  homepage "https://fonts.google.com/specimen/Bitcount+Grid+Single"

  font "BitcountGridSingle[CRSV,ELSH,ELXP,slnt,wght].ttf"

  zap :not_required
end
