cask "font-yeon-sung" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yeonsung/YeonSung-Regular.ttf"
  name "Yeon Sung"
  desc "Handwritten display typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Yeon+Sung"

  font "YeonSung-Regular.ttf"

  zap :not_required
end
