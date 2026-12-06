cask "font-road-rage" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/roadrage/RoadRage-Regular.ttf"
  name "Road Rage"
  desc "Rough-edged display typeface inspired by grunge lettering"
  homepage "https://fonts.google.com/specimen/Road+Rage"

  font "RoadRage-Regular.ttf"

  zap :not_required
end
