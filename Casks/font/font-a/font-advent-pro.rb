cask "font-advent-pro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/adventpro"
  name "Advent Pro"
  desc "Sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Advent+Pro"

  font "AdventPro-Italic[wdth,wght].ttf"
  font "AdventPro[wdth,wght].ttf"

  zap :not_required
end
