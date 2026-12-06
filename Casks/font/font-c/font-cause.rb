cask "font-cause" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cause/Cause%5Bwght%5D.ttf"
  name "Cause"
  desc "Upright script typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Cause"

  font "Cause[wght].ttf"

  zap :not_required
end
