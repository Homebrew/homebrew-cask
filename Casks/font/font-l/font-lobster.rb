cask "font-lobster" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lobster/Lobster-Regular.ttf"
  name "Lobster"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Lobster"

  font "Lobster-Regular.ttf"

  zap :not_required
end
