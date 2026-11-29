cask "font-michroma" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/michroma/Michroma-Regular.ttf"
  name "Michroma"
  desc "Squarish sans serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Michroma"

  font "Michroma-Regular.ttf"

  zap :not_required
end
