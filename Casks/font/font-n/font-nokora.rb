cask "font-nokora" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nokora/Nokora%5Bwght%5D.ttf"
  name "Nokora"
  desc "Neo-grotesque sans serif typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Nokora"

  font "Nokora[wght].ttf"

  zap :not_required
end
