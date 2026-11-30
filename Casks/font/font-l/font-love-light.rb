cask "font-love-light" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lovelight/LoveLight-Regular.ttf"
  name "Love Light"
  desc "Formal script typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Love+Light"

  font "LoveLight-Regular.ttf"

  zap :not_required
end
