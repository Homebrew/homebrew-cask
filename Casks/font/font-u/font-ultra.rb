cask "font-ultra" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/ultra/Ultra-Regular.ttf"
  name "Ultra"
  desc "Serif font"
  homepage "https://fonts.google.com/specimen/Ultra"

  font "Ultra-Regular.ttf"

  zap :not_required
end
