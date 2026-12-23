cask "font-tourney" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/tourney"
  name "Tourney"
  desc "Geometric sans serif display typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Tourney"

  font "Tourney-Italic[wdth,wght].ttf"
  font "Tourney[wdth,wght].ttf"

  zap :not_required
end
