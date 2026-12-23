cask "font-lacquer" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lacquer/Lacquer-Regular.ttf"
  name "Lacquer"
  desc "Brush script display typeface by Niki Polyocan and Eli Block"
  homepage "https://fonts.google.com/specimen/Lacquer"

  font "Lacquer-Regular.ttf"

  zap :not_required
end
