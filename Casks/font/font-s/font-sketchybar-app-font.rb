cask "font-sketchybar-app-font" do
  version "3.0.54"
  sha256 "e9d61673eaa614a01951234061c84347667eaec6e875251adb6e844b09b5bd0a"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
