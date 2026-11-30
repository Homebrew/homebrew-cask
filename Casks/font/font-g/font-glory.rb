cask "font-glory" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/glory"
  name "Glory"
  desc "Squarish sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Glory"

  font "Glory-Italic[wght].ttf"
  font "Glory[wght].ttf"

  zap :not_required
end
