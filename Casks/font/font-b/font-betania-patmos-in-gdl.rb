cask "font-betania-patmos-in-gdl" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/betaniapatmosingdl/BetaniaPatmosInGDL-Regular.ttf"
  name "Betania Patmos In GDL"
  desc "Upright script typeface by Carolina Giovagnoli"
  homepage "https://fonts.google.com/specimen/Betania+Patmos+In+GDL"

  font "BetaniaPatmosInGDL-Regular.ttf"

  zap :not_required
end
