cask "font-bitcount-prop-double" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bitcountpropdouble/BitcountPropDouble%5BCRSV%2CELSH%2CELXP%2Cslnt%2Cwght%5D.ttf"
  name "Bitcount Prop Double"
  desc "Proportional pixel typeface with two-pixel stems"
  homepage "https://fonts.google.com/specimen/Bitcount+Prop+Double"

  font "BitcountPropDouble[CRSV,ELSH,ELXP,slnt,wght].ttf"

  zap :not_required
end
