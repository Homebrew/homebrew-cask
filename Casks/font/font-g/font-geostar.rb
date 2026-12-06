cask "font-geostar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/geostar/Geostar-Regular.ttf"
  name "Geostar"
  desc "Inline display typeface by Joe Prince"
  homepage "https://fonts.google.com/specimen/Geostar"

  font "Geostar-Regular.ttf"

  zap :not_required
end
