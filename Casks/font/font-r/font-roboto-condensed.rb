cask "font-roboto-condensed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/robotocondensed"
  name "Roboto Condensed"
  desc "Condensed neo-grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Roboto+Condensed"

  font "RobotoCondensed-Italic[wght].ttf"
  font "RobotoCondensed[wght].ttf"

  zap :not_required
end
