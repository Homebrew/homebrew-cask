cask "font-pompiere" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pompiere/Pompiere-Regular.ttf"
  name "Pompiere"
  desc "Art Deco display typeface by Karolina Lach"
  homepage "https://fonts.google.com/specimen/Pompiere"

  font "Pompiere-Regular.ttf"

  zap :not_required
end
