cask "font-comfortaa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/comfortaa/Comfortaa%5Bwght%5D.ttf"
  name "Comfortaa"
  desc "Rounded sans serif display typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Comfortaa"

  font "Comfortaa[wght].ttf"

  zap :not_required
end
