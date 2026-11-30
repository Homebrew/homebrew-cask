cask "font-over-the-rainbow" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/overtherainbow/OvertheRainbow.ttf"
  name "Over the Rainbow"
  desc "Informal script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Over+the+Rainbow"

  font "OvertheRainbow.ttf"

  zap :not_required
end
