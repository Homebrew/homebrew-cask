cask "font-blaka-hollow" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/blakahollow/BlakaHollow-Regular.ttf"
  name "Blaka Hollow"
  desc "Outline display typeface combining Latin blackletter and Arabic Kufic forms"
  homepage "https://fonts.google.com/specimen/Blaka+Hollow"

  font "BlakaHollow-Regular.ttf"

  zap :not_required
end
