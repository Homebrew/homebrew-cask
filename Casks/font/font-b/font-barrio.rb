cask "font-barrio" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/barrio/Barrio-Regular.ttf"
  name "Barrio"
  desc "Display typeface by Omnibus-Type"
  homepage "https://fonts.google.com/specimen/Barrio"

  font "Barrio-Regular.ttf"

  zap :not_required
end
