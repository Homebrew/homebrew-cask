cask "font-kranky" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/kranky/Kranky-Regular.ttf"
  name "Kranky"
  desc "Distressed display typeface by Sideshow"
  homepage "https://fonts.google.com/specimen/Kranky"

  font "Kranky-Regular.ttf"

  zap :not_required
end
