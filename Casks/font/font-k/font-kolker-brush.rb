cask "font-kolker-brush" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kolkerbrush/KolkerBrush-Regular.ttf"
  name "Kolker Brush"
  desc "Brush script typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Kolker+Brush"

  font "KolkerBrush-Regular.ttf"

  zap :not_required
end
