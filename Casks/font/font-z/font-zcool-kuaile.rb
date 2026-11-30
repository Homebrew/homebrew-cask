cask "font-zcool-kuaile" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/zcoolkuaile/ZCOOLKuaiLe-Regular.ttf"
  name "ZCOOL KuaiLe"
  desc "Sans serif typeface for Simplified Chinese and Latin"
  homepage "https://fonts.google.com/specimen/ZCOOL+KuaiLe"

  font "ZCOOLKuaiLe-Regular.ttf"

  zap :not_required
end
