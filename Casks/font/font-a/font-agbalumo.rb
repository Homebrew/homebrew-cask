cask "font-agbalumo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/agbalumo/Agbalumo-Regular.ttf"
  name "Agbalumo"
  desc "Brush script display typeface"
  homepage "https://fonts.google.com/specimen/Agbalumo"

  font "Agbalumo-Regular.ttf"

  zap :not_required
end
