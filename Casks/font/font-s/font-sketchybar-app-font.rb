cask "font-sketchybar-app-font" do
  version "3.0.39"
  sha256 "85e5d8eafd492255d0c441ab534e84ea849a148bf0bafd18e85e62128f4c62db"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
