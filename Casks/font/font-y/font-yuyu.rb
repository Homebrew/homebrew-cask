cask "font-yuyu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yuyu/Yuyu-Regular.ttf"
  name "Yuyu"
  desc "Informal script typeface by Julia García López"
  homepage "https://fonts.google.com/specimen/Yuyu"

  font "Yuyu-Regular.ttf"

  zap :not_required
end
