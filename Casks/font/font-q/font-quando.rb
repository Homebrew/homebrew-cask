cask "font-quando" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/quando/Quando-Regular.ttf"
  name "Quando"
  desc "Serif typeface by Joana Correia"
  homepage "https://fonts.google.com/specimen/Quando"

  font "Quando-Regular.ttf"

  zap :not_required
end
