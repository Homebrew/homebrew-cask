cask "font-catamaran" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/catamaran/Catamaran%5Bwght%5D.ttf"
  name "Catamaran"
  desc "Neo-grotesque sans serif typeface for Tamil and Latin"
  homepage "https://fonts.google.com/specimen/Catamaran"

  font "Catamaran[wght].ttf"

  zap :not_required
end
