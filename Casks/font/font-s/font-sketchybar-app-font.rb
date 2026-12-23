cask "font-sketchybar-app-font" do
  version "3.0.55"
  sha256 "2f4238be96b4427d0bd942f53fc36d064ad2155b7ade37f6ecd1e44b27bee58b"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
