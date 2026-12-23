cask "font-walter-turncoat" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/walterturncoat/WalterTurncoat-Regular.ttf"
  name "Walter Turncoat"
  desc "Informal script typeface by Sideshow"
  homepage "https://fonts.google.com/specimen/Walter+Turncoat"

  font "WalterTurncoat-Regular.ttf"

  zap :not_required
end
