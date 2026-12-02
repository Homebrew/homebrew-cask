cask "font-sketchybar-app-font" do
  version "3.0.38"
  sha256 "95ddf8c3db896d782d3c82ada3500e2a66356da98021bde1eaddcb3a2281c46c"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
