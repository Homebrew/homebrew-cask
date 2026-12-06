cask "font-tasa-explorer" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tasaexplorer/TASAExplorer%5Bwght%5D.ttf"
  name "TASA Explorer"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/TASA+Explorer"

  font "TASAExplorer[wght].ttf"

  zap :not_required
end
