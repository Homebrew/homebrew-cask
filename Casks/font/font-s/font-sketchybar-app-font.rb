cask "font-sketchybar-app-font" do
  version "3.0.41"
  sha256 "0f35cff4744970329de60baecd09110bf7083fbfd093c940d33b109dffdcb373"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
