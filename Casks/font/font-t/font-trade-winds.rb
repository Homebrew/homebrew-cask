cask "font-trade-winds" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tradewinds/TradeWinds-Regular.ttf"
  name "Trade Winds"
  desc "Distressed display typeface by Sideshow"
  homepage "https://fonts.google.com/specimen/Trade+Winds"

  font "TradeWinds-Regular.ttf"

  zap :not_required
end
