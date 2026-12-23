cask "font-snowburst-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/snowburstone/SnowburstOne-Regular.ttf"
  name "Snowburst One"
  desc "Display typeface by Annet Stirling"
  homepage "https://fonts.google.com/specimen/Snowburst+One"

  font "SnowburstOne-Regular.ttf"

  zap :not_required
end
