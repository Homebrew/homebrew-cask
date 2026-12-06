cask "font-playfair" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/playfair"
  name "Playfair"
  desc "Didone serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Playfair"

  font "Playfair-Italic[opsz,wdth,wght].ttf"
  font "Playfair[opsz,wdth,wght].ttf"

  zap :not_required
end
