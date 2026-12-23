cask "font-teko" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/teko/Teko%5Bwght%5D.ttf"
  name "Teko"
  desc "Sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Teko"

  font "Teko[wght].ttf"

  zap :not_required
end
