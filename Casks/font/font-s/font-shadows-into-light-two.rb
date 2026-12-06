cask "font-shadows-into-light-two" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/shadowsintolighttwo/ShadowsIntoLightTwo-Regular.ttf"
  name "Shadows Into Light Two"
  desc "Informal script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Shadows+Into+Light+Two"

  font "ShadowsIntoLightTwo-Regular.ttf"

  zap :not_required
end
