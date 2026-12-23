cask "font-bungee-outline" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bungeeoutline/BungeeOutline-Regular.ttf"
  name "Bungee Outline"
  desc "Outlined sign lettering for horizontal and vertical text"
  homepage "https://fonts.google.com/specimen/Bungee+Outline"

  font "BungeeOutline-Regular.ttf"

  zap :not_required
end
