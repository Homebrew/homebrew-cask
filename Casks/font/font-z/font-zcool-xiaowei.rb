cask "font-zcool-xiaowei" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/zcoolxiaowei/ZCOOLXiaoWei-Regular.ttf"
  name "ZCOOL XiaoWei"
  desc "Humanist sans serif typeface for Simplified Chinese and Latin"
  homepage "https://fonts.google.com/specimen/ZCOOL+XiaoWei"

  font "ZCOOLXiaoWei-Regular.ttf"

  zap :not_required
end
