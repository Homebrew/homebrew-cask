cask "font-tasa-orbiter" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tasaorbiter/TASAOrbiter%5Bwght%5D.ttf"
  name "TASA Orbiter"
  desc "Neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/TASA+Orbiter"

  font "TASAOrbiter[wght].ttf"

  zap :not_required
end
