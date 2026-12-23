cask "font-radio-canada" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/radiocanada"
  name "Radio Canada"
  desc "Humanist sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Radio+Canada"

  font "RadioCanada-Italic[wdth,wght].ttf"
  font "RadioCanada[wdth,wght].ttf"

  zap :not_required
end
