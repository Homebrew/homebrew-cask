cask "font-zcool-qingke-huangyou" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/zcoolqingkehuangyou/ZCOOLQingKeHuangYou-Regular.ttf"
  name "ZCOOL QingKe HuangYou"
  desc "Squarish sans serif typeface for Simplified Chinese and Latin"
  homepage "https://fonts.google.com/specimen/ZCOOL+QingKe+HuangYou"

  font "ZCOOLQingKeHuangYou-Regular.ttf"

  zap :not_required
end
