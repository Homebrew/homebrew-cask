cask "font-ewert" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ewert/Ewert-Regular.ttf"
  name "Ewert"
  desc "Tuscan display typeface by Johan Kallas and Mihkel Virkus"
  homepage "https://fonts.google.com/specimen/Ewert"

  font "Ewert-Regular.ttf"

  zap :not_required
end
