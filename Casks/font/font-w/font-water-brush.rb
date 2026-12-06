cask "font-water-brush" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/waterbrush/WaterBrush-Regular.ttf"
  name "Water Brush"
  desc "Script typeface with the dry texture of brush strokes on watercolour paper"
  homepage "https://fonts.google.com/specimen/Water+Brush"

  font "WaterBrush-Regular.ttf"

  zap :not_required
end
