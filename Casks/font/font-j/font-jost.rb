cask "font-jost" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/jost"
  name "Jost"
  desc "Geometric sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Jost"

  font "Jost-Italic[wght].ttf"
  font "Jost[wght].ttf"

  zap :not_required
end
