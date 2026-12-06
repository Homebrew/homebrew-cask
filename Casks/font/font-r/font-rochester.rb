cask "font-rochester" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/rochester/Rochester-Regular.ttf"
  name "Rochester"
  desc "Informal script typeface by Sideshow"
  homepage "https://fonts.google.com/specimen/Rochester"

  font "Rochester-Regular.ttf"

  zap :not_required
end
