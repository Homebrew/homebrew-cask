cask "font-bungee-shade" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bungeeshade/BungeeShade-Regular.ttf"
  name "Bungee Shade"
  desc "Dimensional sign lettering with a block shadow"
  homepage "https://fonts.google.com/specimen/Bungee+Shade"

  font "BungeeShade-Regular.ttf"

  zap :not_required
end
