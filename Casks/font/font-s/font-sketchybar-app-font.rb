cask "font-sketchybar-app-font" do
  version "3.0.40"
  sha256 "77e084272e8e9f1fceb4056768664c538cc9b99fd218d1f2610b3ea5dc2e9e81"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
