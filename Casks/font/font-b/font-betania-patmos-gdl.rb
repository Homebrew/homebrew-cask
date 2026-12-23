cask "font-betania-patmos-gdl" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/betaniapatmosgdl/BetaniaPatmosGDL-Regular.ttf"
  name "Betania Patmos GDL"
  desc "Upright script typeface by Carolina Giovagnoli"
  homepage "https://fonts.google.com/specimen/Betania+Patmos+GDL"

  font "BetaniaPatmosGDL-Regular.ttf"

  zap :not_required
end
