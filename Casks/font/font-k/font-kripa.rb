cask "font-kripa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kripa/Kripa%5Bwght%5D.ttf"
  name "Kripa"
  desc "Sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Kripa"

  font "Kripa[wght].ttf"

  zap :not_required
end
