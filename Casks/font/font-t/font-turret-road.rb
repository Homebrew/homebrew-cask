cask "font-turret-road" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/turretroad"
  name "Turret Road"
  desc "Display typeface by Dale Sattler"
  homepage "https://fonts.google.com/specimen/Turret+Road"

  font "TurretRoad-Bold.ttf"
  font "TurretRoad-ExtraBold.ttf"
  font "TurretRoad-ExtraLight.ttf"
  font "TurretRoad-Light.ttf"
  font "TurretRoad-Medium.ttf"
  font "TurretRoad-Regular.ttf"

  zap :not_required
end
