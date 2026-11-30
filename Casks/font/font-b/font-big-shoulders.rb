cask "font-big-shoulders" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bigshoulders/BigShoulders%5Bopsz%2Cwght%5D.ttf"
  name "Big Shoulders"
  desc "Display typeface with variable weight and optical size"
  homepage "https://fonts.google.com/specimen/Big+Shoulders"

  font "BigShoulders[opsz,wght].ttf"

  zap :not_required
end
