cask "font-yeseva-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yesevaone/YesevaOne-Regular.ttf"
  name "Yeseva One"
  desc "Didone serif display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Yeseva+One"

  font "YesevaOne-Regular.ttf"

  zap :not_required
end
