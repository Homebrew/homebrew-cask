cask "font-pliant" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/pliant"
  name "Pliant"
  desc "Geometric sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Pliant"

  font "Pliant-Italic[wdth,wght].ttf"
  font "Pliant[wdth,wght].ttf"

  zap :not_required
end
