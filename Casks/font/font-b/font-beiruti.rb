cask "font-beiruti" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/beiruti/Beiruti%5Bwght%5D.ttf"
  name "Beiruti"
  desc "Squarish sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Beiruti"

  font "Beiruti[wght].ttf"

  zap :not_required
end
