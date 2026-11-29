cask "font-moderustic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/moderustic/Moderustic%5Bwght%5D.ttf"
  name "Moderustic"
  desc "Humanist sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Moderustic"

  font "Moderustic[wght].ttf"

  zap :not_required
end
