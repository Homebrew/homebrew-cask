cask "font-rokkitt" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/rokkitt"
  name "Rokkitt"
  desc "Geometric slab serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Rokkitt"

  font "Rokkitt-Italic[wght].ttf"
  font "Rokkitt[wght].ttf"

  zap :not_required
end
