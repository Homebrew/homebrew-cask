cask "font-oswald" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/oswald/Oswald%5Bwght%5D.ttf"
  name "Oswald"
  desc "Grotesque sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Oswald"

  font "Oswald[wght].ttf"

  zap :not_required
end
