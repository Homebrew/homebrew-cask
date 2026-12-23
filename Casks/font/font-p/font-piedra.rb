cask "font-piedra" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/piedra/Piedra-Regular.ttf"
  name "Piedra"
  desc "Distressed display typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Piedra"

  font "Piedra-Regular.ttf"

  zap :not_required
end
