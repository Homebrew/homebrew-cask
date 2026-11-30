cask "font-young-serif" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/youngserif/YoungSerif-Regular.ttf"
  name "Young Serif"
  desc "Old-style serif typeface by Bastien Sozeau"
  homepage "https://fonts.google.com/specimen/Young+Serif"

  font "YoungSerif-Regular.ttf"

  zap :not_required
end
