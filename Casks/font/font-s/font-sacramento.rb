cask "font-sacramento" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sacramento/Sacramento-Regular.ttf"
  name "Sacramento"
  desc "Informal script typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Sacramento"

  font "Sacramento-Regular.ttf"

  zap :not_required
end
