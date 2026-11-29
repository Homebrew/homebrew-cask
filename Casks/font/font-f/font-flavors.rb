cask "font-flavors" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/flavors/Flavors-Regular.ttf"
  name "Flavors"
  desc "Display typeface by Sideshow"
  homepage "https://fonts.google.com/specimen/Flavors"

  font "Flavors-Regular.ttf"

  zap :not_required
end
