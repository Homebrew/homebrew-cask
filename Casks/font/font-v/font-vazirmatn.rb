cask "font-vazirmatn" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/vazirmatn/Vazirmatn%5Bwght%5D.ttf"
  name "Vazirmatn"
  desc "Neo-grotesque sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Vazirmatn"

  font "Vazirmatn[wght].ttf"

  zap :not_required
end
