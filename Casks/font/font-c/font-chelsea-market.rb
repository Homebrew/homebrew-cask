cask "font-chelsea-market" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/chelseamarket/ChelseaMarket-Regular.ttf"
  name "Chelsea Market"
  desc "Distressed display typeface by Tart Workshop"
  homepage "https://fonts.google.com/specimen/Chelsea+Market"

  font "ChelseaMarket-Regular.ttf"

  zap :not_required
end
