cask "font-alyamama" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/alyamama/Alyamama%5Bwght%5D.ttf"
  name "Alyamama"
  desc "Transitional serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Alyamama"

  font "Alyamama[wght].ttf"

  zap :not_required
end
