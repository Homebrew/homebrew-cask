cask "font-cormorant-infant" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cormorantinfant"
  name "Cormorant Infant"
  desc "Old-style serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Cormorant+Infant"

  font "CormorantInfant-Italic[wght].ttf"
  font "CormorantInfant[wght].ttf"

  zap :not_required
end
