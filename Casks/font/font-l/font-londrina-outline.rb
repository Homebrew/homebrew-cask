cask "font-londrina-outline" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/londrinaoutline/LondrinaOutline-Regular.ttf"
  name "Londrina Outline"
  desc "Grotesque sans serif display typeface by Marcelo Magalhães"
  homepage "https://fonts.google.com/specimen/Londrina+Outline"

  font "LondrinaOutline-Regular.ttf"

  zap :not_required
end
