cask "font-cormorant-garamond" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cormorantgaramond"
  name "Cormorant Garamond"
  desc "Old-style serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Cormorant+Garamond"

  font "CormorantGaramond-Italic[wght].ttf"
  font "CormorantGaramond[wght].ttf"

  zap :not_required
end
