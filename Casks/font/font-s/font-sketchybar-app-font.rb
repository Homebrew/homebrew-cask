cask "font-sketchybar-app-font" do
  version "3.0.44"
  sha256 "dd007726936b785d0297d04925e8e3952c8a17b493b84317532dc9eb86654fd4"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
