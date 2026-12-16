cask "font-sketchybar-app-font" do
  version "3.0.51"
  sha256 "1b6b925b27ba16667af938ccfdd88e2e121f155b12714be26fec01ac34e291b5"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
