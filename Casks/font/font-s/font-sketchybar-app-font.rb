cask "font-sketchybar-app-font" do
  version "3.0.45"
  sha256 "d1cbd3907b029fa15b15babd52ee390bccf3f753f51c30ca715faf6e0bc06693"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
