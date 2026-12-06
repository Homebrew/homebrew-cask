cask "font-shadows-into-light" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/shadowsintolight/ShadowsIntoLight.ttf"
  name "Shadows Into Light"
  desc "Informal script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Shadows+Into+Light"

  font "ShadowsIntoLight.ttf"

  zap :not_required
end
