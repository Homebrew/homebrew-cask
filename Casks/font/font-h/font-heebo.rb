cask "font-heebo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/heebo/Heebo%5Bwght%5D.ttf"
  name "Heebo"
  desc "Grotesque sans serif typeface for Hebrew and Latin"
  homepage "https://fonts.google.com/specimen/Heebo"

  font "Heebo[wght].ttf"

  zap :not_required
end
