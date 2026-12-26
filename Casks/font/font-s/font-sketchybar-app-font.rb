cask "font-sketchybar-app-font" do
  version "3.0.58"
  sha256 "09ba698bbbf5a40003a01c7b2d1142a869010e188081819ed2f4482334987c7a"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
