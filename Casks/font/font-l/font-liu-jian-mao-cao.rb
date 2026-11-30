cask "font-liu-jian-mao-cao" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/liujianmaocao/LiuJianMaoCao-Regular.ttf"
  name "Liu Jian Mao Cao"
  desc "Upright script typeface for Simplified Chinese and Latin"
  homepage "https://fonts.google.com/specimen/Liu+Jian+Mao+Cao"

  font "LiuJianMaoCao-Regular.ttf"

  zap :not_required
end
