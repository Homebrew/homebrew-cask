cask "font-pathway-extreme" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/pathwayextreme"
  name "Pathway Extreme"
  desc "Squarish sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Pathway+Extreme"

  font "PathwayExtreme-Italic[opsz,wdth,wght].ttf"
  font "PathwayExtreme[opsz,wdth,wght].ttf"

  zap :not_required
end
