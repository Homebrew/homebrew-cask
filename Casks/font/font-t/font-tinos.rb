cask "font-tinos" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/tinos"
  name "Tinos"
  desc "Transitional serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Tinos"

  font "Tinos-Bold.ttf"
  font "Tinos-BoldItalic.ttf"
  font "Tinos-Italic.ttf"
  font "Tinos-Regular.ttf"

  zap :not_required
end
