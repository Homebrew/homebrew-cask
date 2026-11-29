cask "font-farsan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/farsan/Farsan-Regular.ttf"
  name "Farsan"
  desc "Handwritten display typeface for Gujarati and Latin"
  homepage "https://fonts.google.com/specimen/Farsan"

  font "Farsan-Regular.ttf"

  zap :not_required
end
