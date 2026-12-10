cask "font-sketchybar-app-font" do
  version "3.0.46"
  sha256 "9ede1397b74c1998f7606f58aa5d90ba78cb3c1c957cc6c79099b456e77ca00e"

  url "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v#{version}/sketchybar-app-font.ttf"
  name "sketchybar-app-font"
  desc "Application icon font for SketchyBar"
  homepage "https://github.com/kvndrsslr/sketchybar-app-font"

  font "sketchybar-app-font.ttf"

  zap :not_required
end
