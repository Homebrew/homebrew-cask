cask "font-baloo-2" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/baloo2/Baloo2%5Bwght%5D.ttf"
  name "Baloo 2"
  desc "Rounded sans serif display typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Baloo+2"

  font "Baloo2[wght].ttf"

  zap :not_required
end
