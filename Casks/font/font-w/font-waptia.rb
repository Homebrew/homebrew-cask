cask "font-waptia" do
  version :latest
  sha256 :no_check

  url "https://moji-waku.com/download/waptia.zip"
  name "WAPTIA"
  desc "Latin display typeface from Moji-Waku in light and thin weights"
  homepage "https://moji-waku.com/waptia/index.html"

  font "waptia/Waptia-Light.otf"
  font "waptia/Waptia-Thin.otf"

  zap :not_required
end
