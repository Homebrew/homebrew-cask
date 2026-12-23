cask "font-bakbak-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bakbakone/BakbakOne-Regular.ttf"
  name "Bakbak One"
  desc "Squarish sans serif display typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Bakbak+One"

  font "BakbakOne-Regular.ttf"

  zap :not_required
end
