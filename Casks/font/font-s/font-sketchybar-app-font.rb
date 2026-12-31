cask "font-sketchybar-app-font" do
  version "3.0.60"
  sha256 "e0438a0392b92a70f6f4435030a9faeab889501af71421e4e50c7fac4f775ae4"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
