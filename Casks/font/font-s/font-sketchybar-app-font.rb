cask "font-sketchybar-app-font" do
  version "3.0.48"
  sha256 "ba15e2716c5e00d200efcd22e4f9a174d420cc64306ccf7a794d05049a568e04"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
