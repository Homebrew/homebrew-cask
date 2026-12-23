cask "font-sketchybar-app-font" do
  version "3.0.56"
  sha256 "495afe09761438bcc08e1098cb9241fed465bd1d0a8a8316eba979728a3646fb"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
