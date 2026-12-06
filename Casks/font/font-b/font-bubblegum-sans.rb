cask "font-bubblegum-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bubblegumsans/BubblegumSans-Regular.ttf"
  name "Bubblegum Sans"
  desc "Informal script display typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Bubblegum+Sans"

  font "BubblegumSans-Regular.ttf"

  zap :not_required
end
