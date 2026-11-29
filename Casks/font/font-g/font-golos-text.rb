cask "font-golos-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/golostext/GolosText%5Bwght%5D.ttf"
  name "Golos Text"
  desc "Neo-grotesque sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Golos+Text"

  font "GolosText[wght].ttf"

  zap :not_required
end
