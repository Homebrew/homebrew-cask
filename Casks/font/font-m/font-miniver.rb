cask "font-miniver" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/miniver/Miniver-Regular.ttf"
  name "Miniver"
  desc "Informal script display typeface by Open Window"
  homepage "https://fonts.google.com/specimen/Miniver"

  font "Miniver-Regular.ttf"

  zap :not_required
end
