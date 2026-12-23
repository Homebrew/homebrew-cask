cask "font-yatra-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yatraone/YatraOne-Regular.ttf"
  name "Yatra One"
  desc "Brush script display typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Yatra+One"

  font "YatraOne-Regular.ttf"

  zap :not_required
end
