cask "font-galada" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/galada/Galada-Regular.ttf"
  name "Galada"
  desc "Informal script display typeface for Bengali and Latin"
  homepage "https://fonts.google.com/specimen/Galada"

  font "Galada-Regular.ttf"

  zap :not_required
end
