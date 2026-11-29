cask "font-barriecito" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/barriecito/Barriecito-Regular.ttf"
  name "Barriecito"
  desc "Display typeface by Omnibus-Type"
  homepage "https://fonts.google.com/specimen/Barriecito"

  font "Barriecito-Regular.ttf"

  zap :not_required
end
