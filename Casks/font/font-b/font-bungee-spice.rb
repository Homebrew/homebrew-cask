cask "font-bungee-spice" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bungeespice/BungeeSpice-Regular.ttf"
  name "Bungee Spice"
  desc "Colour display typeface with shaded, dimensional lettering"
  homepage "https://fonts.google.com/specimen/Bungee+Spice"

  font "BungeeSpice-Regular.ttf"

  zap :not_required
end
