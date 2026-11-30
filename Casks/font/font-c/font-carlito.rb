cask "font-carlito" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/carlito"
  name "Carlito"
  desc "Neo-grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Carlito"

  font "Carlito-Bold.ttf"
  font "Carlito-BoldItalic.ttf"
  font "Carlito-Italic.ttf"
  font "Carlito-Regular.ttf"

  zap :not_required
end
