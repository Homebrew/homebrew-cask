cask "font-sketchybar-app-font" do
  version "3.0.42"
  sha256 "580d16a24cfc1468a3ad4cd96d8ce00f9549cac8508d399d6f730953fa2fadd6"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
