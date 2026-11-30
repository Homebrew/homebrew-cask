cask "font-pangolin" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pangolin/Pangolin-Regular.ttf"
  name "Pangolin"
  desc "Upright script typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Pangolin"

  font "Pangolin-Regular.ttf"

  zap :not_required
end
