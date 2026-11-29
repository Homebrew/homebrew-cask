cask "font-oxanium" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/oxanium/Oxanium%5Bwght%5D.ttf"
  name "Oxanium"
  desc "Squarish sans serif display typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Oxanium"

  font "Oxanium[wght].ttf"

  zap :not_required
end
