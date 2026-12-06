cask "font-margarine" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/margarine/Margarine-Regular.ttf"
  name "Margarine"
  desc "Brush script display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Margarine"

  font "Margarine-Regular.ttf"

  zap :not_required
end
