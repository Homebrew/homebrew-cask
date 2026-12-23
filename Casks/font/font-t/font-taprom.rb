cask "font-taprom" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/taprom/Taprom-Regular.ttf"
  name "Taprom"
  desc "Display typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Taprom"

  font "Taprom-Regular.ttf"

  zap :not_required
end
