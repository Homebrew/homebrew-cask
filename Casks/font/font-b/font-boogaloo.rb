cask "font-boogaloo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/boogaloo/Boogaloo-Regular.ttf"
  name "Boogaloo"
  desc "Informal script display typeface by John Vargas Beltrán"
  homepage "https://fonts.google.com/specimen/Boogaloo"

  font "Boogaloo-Regular.ttf"

  zap :not_required
end
