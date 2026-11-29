cask "font-crafty-girls" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/craftygirls/CraftyGirls-Regular.ttf"
  name "Crafty Girls"
  desc "Brush script typeface by Tart Workshop"
  homepage "https://fonts.google.com/specimen/Crafty+Girls"

  font "CraftyGirls-Regular.ttf"

  zap :not_required
end
