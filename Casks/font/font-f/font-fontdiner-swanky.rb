cask "font-fontdiner-swanky" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/fontdinerswanky/FontdinerSwanky-Regular.ttf"
  name "Fontdiner Swanky"
  desc "Display typeface by Font Diner"
  homepage "https://fonts.google.com/specimen/Fontdiner+Swanky"

  font "FontdinerSwanky-Regular.ttf"

  zap :not_required
end
