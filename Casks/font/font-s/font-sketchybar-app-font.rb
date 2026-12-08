cask "font-sketchybar-app-font" do
  version "3.0.43"
  sha256 "a63d1d7aabace2a0e19d54bf501da006302169c90a3c6f46de1ad5736eefe443"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
