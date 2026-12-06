cask "font-rubik-marker-hatch" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikmarkerhatch/RubikMarkerHatch-Regular.ttf"
  name "Rubik Marker Hatch"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Marker+Hatch"

  font "RubikMarkerHatch-Regular.ttf"

  zap :not_required
end
