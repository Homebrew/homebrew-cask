cask "font-sketchybar-app-font" do
  version "3.0.53"
  sha256 "99d7ba671ef2f73a5b9df6548a4f4434064e2f49cf5b4b3b580a48d31edfc7ca"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
