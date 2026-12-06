cask "font-unbounded" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/unbounded/Unbounded%5Bwght%5D.ttf"
  name "Unbounded"
  desc "Neo-grotesque sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Unbounded"

  font "Unbounded[wght].ttf"

  zap :not_required
end
