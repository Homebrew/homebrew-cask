cask "font-fustat" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fustat/Fustat%5Bwght%5D.ttf"
  name "Fustat"
  desc "Humanist sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Fustat"

  font "Fustat[wght].ttf"

  zap :not_required
end
