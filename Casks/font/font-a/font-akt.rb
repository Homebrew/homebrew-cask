cask "font-akt" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/akt/Akt%5Bwght%5D.ttf"
  name "Akt"
  desc "Grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Akt"

  font "Akt[wght].ttf"

  zap :not_required
end
