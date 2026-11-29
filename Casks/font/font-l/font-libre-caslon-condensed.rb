cask "font-libre-caslon-condensed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/librecasloncondensed"
  name "Libre Caslon Condensed"
  desc "Condensed serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Libre+Caslon+Condensed"

  font "LibreCaslonCondensed-Italic[wght].ttf"
  font "LibreCaslonCondensed[wght].ttf"

  zap :not_required
end
