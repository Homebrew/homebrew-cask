cask "font-sono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sono/Sono%5BMONO%2Cwght%5D.ttf"
  name "Sono"
  desc "Rounded sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Sono"

  font "Sono[MONO,wght].ttf"

  zap :not_required
end
