cask "font-sketchybar-app-font" do
  version "3.0.59"
  sha256 "97809d4e0b06087ed6ca03822a4831f0210dfc47f9cc4e70d3bb20ffa5cebc23"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
