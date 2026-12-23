cask "font-betania-patmos-in" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/betaniapatmosin/BetaniaPatmosIn-Regular.ttf"
  name "Betania Patmos In"
  desc "Upright script typeface by Carolina Giovagnoli"
  homepage "https://fonts.google.com/specimen/Betania+Patmos+In"

  font "BetaniaPatmosIn-Regular.ttf"

  zap :not_required
end
