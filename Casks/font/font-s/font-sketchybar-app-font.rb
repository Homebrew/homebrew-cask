cask "font-sketchybar-app-font" do
  version "3.0.50"
  sha256 "3974dc46c8d999fbc6993234ef920defbdd06bd99fdf531af09af3460ebe11d2"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
