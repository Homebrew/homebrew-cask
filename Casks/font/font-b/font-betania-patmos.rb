cask "font-betania-patmos" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/betaniapatmos/BetaniaPatmos-Regular.ttf"
  name "Betania Patmos"
  desc "Upright script typeface by Carolina Giovagnoli"
  homepage "https://fonts.google.com/specimen/Betania+Patmos"

  font "BetaniaPatmos-Regular.ttf"

  zap :not_required
end
