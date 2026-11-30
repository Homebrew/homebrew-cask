cask "font-sketchybar-app-font" do
  version "3.0.37"
  sha256 "8d48f6a9ece2589e9e24c04c24ac2050b54d112f09d297d8cd11b11d8661c12a"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
