cask "font-kameron" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kameron/Kameron%5Bwght%5D.ttf"
  name "Kameron"
  desc "Clarendon-style slab serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Kameron"

  font "Kameron[wght].ttf"

  zap :not_required
end
