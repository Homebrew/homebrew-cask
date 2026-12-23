cask "font-rock-salt" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/rocksalt/RockSalt-Regular.ttf"
  name "Rock Salt"
  desc "Informal script typeface by Sideshow"
  homepage "https://fonts.google.com/specimen/Rock+Salt"

  font "RockSalt-Regular.ttf"

  zap :not_required
end
