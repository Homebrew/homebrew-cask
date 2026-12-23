cask "font-caveat-brush" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/caveatbrush/CaveatBrush-Regular.ttf"
  name "Caveat Brush"
  desc "Upright script typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Caveat+Brush"

  font "CaveatBrush-Regular.ttf"

  zap :not_required
end
