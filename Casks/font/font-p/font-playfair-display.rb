cask "font-playfair-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/playfairdisplay"
  name "Playfair Display"
  desc "Didone serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Playfair+Display"

  font "PlayfairDisplay-Italic[wght].ttf"
  font "PlayfairDisplay[wght].ttf"

  zap :not_required
end
