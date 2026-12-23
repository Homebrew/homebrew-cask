cask "font-sixtyfour-convergence" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sixtyfourconvergence/SixtyfourConvergence%5BBLED%2CSCAN%2CXELA%2CYELA%5D.ttf"
  name "Sixtyfour Convergence"
  desc "Colour pixel typeface based on Commodore 64 lettering"
  homepage "https://fonts.google.com/specimen/Sixtyfour+Convergence"

  font "SixtyfourConvergence[BLED,SCAN,XELA,YELA].ttf"

  zap :not_required
end
