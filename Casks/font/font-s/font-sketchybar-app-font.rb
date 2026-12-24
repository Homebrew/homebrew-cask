cask "font-sketchybar-app-font" do
  version "3.0.57"
  sha256 "4caa429de81cc196bdebc5dd66101cddfb2e33e81af4639676af4c03b123cd05"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
