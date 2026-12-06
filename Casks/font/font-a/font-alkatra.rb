cask "font-alkatra" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/alkatra/Alkatra%5Bwght%5D.ttf"
  name "Alkatra"
  desc "Informal script display typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Alkatra"

  font "Alkatra[wght].ttf"

  zap :not_required
end
