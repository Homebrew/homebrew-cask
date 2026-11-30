cask "font-pirata-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pirataone/PirataOne-Regular.ttf"
  name "Pirata One"
  desc "Blackletter typeface by Rodrigo Fuenzalida and Nicolas Massi"
  homepage "https://fonts.google.com/specimen/Pirata+One"

  font "PirataOne-Regular.ttf"

  zap :not_required
end
