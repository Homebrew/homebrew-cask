cask "font-rock-3d" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rock3d/Rock3D-Regular.ttf"
  name "Rock 3D"
  desc "Distressed display typeface for Japanese kana and Latin"
  homepage "https://fonts.google.com/specimen/Rock+3D"

  font "Rock3D-Regular.ttf"

  zap :not_required
end
