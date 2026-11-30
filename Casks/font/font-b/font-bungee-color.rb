cask "font-bungee-color" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bungeecolor/BungeeColor-Regular.ttf"
  name "Bungee Color"
  desc "Multicolour display typeface based on urban signage"
  homepage "https://fonts.google.com/specimen/Bungee+Color"

  font "BungeeColor-Regular.ttf"

  zap :not_required
end
