cask "font-zhi-mang-xing" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/zhimangxing/ZhiMangXing-Regular.ttf"
  name "Zhi Mang Xing"
  desc "Handwritten typeface for Simplified Chinese and Latin"
  homepage "https://fonts.google.com/specimen/Zhi+Mang+Xing"

  font "ZhiMangXing-Regular.ttf"

  zap :not_required
end
