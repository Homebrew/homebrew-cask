cask "font-mountains-of-christmas" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "apache/mountainsofchristmas"
  name "Mountains of Christmas"
  desc "Display typeface by Tart Workshop"
  homepage "https://fonts.google.com/specimen/Mountains+of+Christmas"

  font "MountainsofChristmas-Bold.ttf"
  font "MountainsofChristmas-Regular.ttf"

  zap :not_required
end
