cask "font-armata" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/armata/Armata-Regular.ttf"
  name "Armata"
  desc "Squarish sans serif typeface by Viktoriya Grabowska"
  homepage "https://fonts.google.com/specimen/Armata"

  font "Armata-Regular.ttf"

  zap :not_required
end
