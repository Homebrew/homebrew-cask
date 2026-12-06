cask "font-radley" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/radley"
  name "Radley"
  desc "Old-style serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Radley"

  font "Radley-Italic.ttf"
  font "Radley-Regular.ttf"

  zap :not_required
end
