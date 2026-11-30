cask "font-lemon" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lemon/Lemon-Regular.ttf"
  name "Lemon"
  desc "Brush script display typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Lemon"

  font "Lemon-Regular.ttf"

  zap :not_required
end
