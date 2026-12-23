cask "font-hachi-maru-pop" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hachimarupop/HachiMaruPop-Regular.ttf"
  name "Hachi Maru Pop"
  desc "Brush script typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Hachi+Maru+Pop"

  font "HachiMaruPop-Regular.ttf"

  zap :not_required
end
