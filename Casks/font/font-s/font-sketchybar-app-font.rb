cask "font-sketchybar-app-font" do
  version "3.0.61"
  sha256 "81e3faf97b0aa07aef7e0697e2a0b63b887de54a331cd255c98407e93e1e733f"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
