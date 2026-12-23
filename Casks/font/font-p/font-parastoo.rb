cask "font-parastoo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/parastoo/Parastoo%5Bwght%5D.ttf"
  name "Parastoo"
  desc "Transitional serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Parastoo"

  font "Parastoo[wght].ttf"

  zap :not_required
end
