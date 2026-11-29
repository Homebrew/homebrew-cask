cask "font-permanent-marker" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/permanentmarker/PermanentMarker-Regular.ttf"
  name "Permanent Marker"
  desc "Brush script typeface by Font Diner"
  homepage "https://fonts.google.com/specimen/Permanent+Marker"

  font "PermanentMarker-Regular.ttf"

  zap :not_required
end
