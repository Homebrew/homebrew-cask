cask "font-sketchybar-app-font" do
  version "3.0.52"
  sha256 "d928dd0cb734d6465ac58d8889a179672de49886face35d1b36f3df87c9b81f1"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
