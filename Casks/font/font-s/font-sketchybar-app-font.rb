cask "font-sketchybar-app-font" do
  version "3.0.47"
  sha256 "37406ee7e4bf1e316101da94663db5d52b28c2d5a0a6894fea458a0bdf44ba2f"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
