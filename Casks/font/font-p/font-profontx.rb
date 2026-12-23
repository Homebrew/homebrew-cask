cask "font-profontx" do
  version :latest
  sha256 :no_check

  url "https://www.faisal.com/software/profontx/ProFontX.zip"
  name "ProFontX"
  desc "Monospaced programming typeface for small point sizes"
  homepage "https://www.faisal.com/software/profontx/"

  font "ProFontX/ProFontX"

  zap :not_required
end
