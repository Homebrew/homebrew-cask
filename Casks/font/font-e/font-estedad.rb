cask "font-estedad" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/estedad/Estedad%5Bwght%5D.ttf"
  name "Estedad"
  desc "Humanist sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Estedad"

  font "Estedad[wght].ttf"

  zap :not_required
end
