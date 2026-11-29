cask "font-slackey" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/slackey/Slackey-Regular.ttf"
  name "Slackey"
  desc "Display font"
  homepage "https://fonts.google.com/specimen/Slackey"

  font "Slackey-Regular.ttf"

  zap :not_required
end
