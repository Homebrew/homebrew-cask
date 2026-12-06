cask "font-bungee-inline" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bungeeinline/BungeeInline-Regular.ttf"
  name "Bungee Inline"
  desc "Sign lettering with a second line drawn inside each stroke"
  homepage "https://fonts.google.com/specimen/Bungee+Inline"

  font "BungeeInline-Regular.ttf"

  zap :not_required
end
