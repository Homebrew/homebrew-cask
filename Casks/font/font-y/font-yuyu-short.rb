cask "font-yuyu-short" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yuyushort/YuyuShort-Regular.ttf"
  name "Yuyu Short"
  desc "Informal script typeface by Julia García López"
  homepage "https://fonts.google.com/specimen/Yuyu+Short"

  font "YuyuShort-Regular.ttf"

  zap :not_required
end
