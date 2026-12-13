cask "font-sketchybar-app-font" do
  version "3.0.49"
  sha256 "94784a980532519d2d45dac03a4ef7b33330bfa46286d1f90105e4b21e59c0c3"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
