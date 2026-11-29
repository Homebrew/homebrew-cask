cask "font-salsa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/salsa/Salsa-Regular.ttf"
  name "Salsa"
  desc "Display typeface by John Vargas Beltrán"
  homepage "https://fonts.google.com/specimen/Salsa"

  font "Salsa-Regular.ttf"

  zap :not_required
end
