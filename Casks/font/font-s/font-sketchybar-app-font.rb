cask "font-sketchybar-app-font" do
  version "3.0.36"
  sha256 "e8984a66d89b431bfe6c386daaedb27548baf95b3420ba827d7b711c0bd92997"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
