cask "font-bubbler-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bubblerone/BubblerOne-Regular.ttf"
  name "Bubbler One"
  desc "Sans serif typeface by Brenda Gallo"
  homepage "https://fonts.google.com/specimen/Bubbler+One"

  font "BubblerOne-Regular.ttf"

  zap :not_required
end
