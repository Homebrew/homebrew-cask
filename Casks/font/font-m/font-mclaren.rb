cask "font-mclaren" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mclaren/McLaren-Regular.ttf"
  name "McLaren"
  desc "Display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/McLaren"

  font "McLaren-Regular.ttf"

  zap :not_required
end
