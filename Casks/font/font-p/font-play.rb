cask "font-play" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/play"
  name "Play"
  desc "Squarish sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Play"

  font "Play-Bold.ttf"
  font "Play-Regular.ttf"

  zap :not_required
end
