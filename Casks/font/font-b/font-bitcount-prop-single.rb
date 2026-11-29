cask "font-bitcount-prop-single" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bitcountpropsingle/BitcountPropSingle%5BCRSV%2CELSH%2CELXP%2Cslnt%2Cwght%5D.ttf"
  name "Bitcount Prop Single"
  desc "Proportional pixel typeface with one-pixel stems"
  homepage "https://fonts.google.com/specimen/Bitcount+Prop+Single"

  font "BitcountPropSingle[CRSV,ELSH,ELXP,slnt,wght].ttf"

  zap :not_required
end
