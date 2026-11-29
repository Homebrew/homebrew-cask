cask "font-luckiest-guy" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/luckiestguy/LuckiestGuy-Regular.ttf"
  name "Luckiest Guy"
  desc "Display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Luckiest+Guy"

  font "LuckiestGuy-Regular.ttf"

  zap :not_required
end
