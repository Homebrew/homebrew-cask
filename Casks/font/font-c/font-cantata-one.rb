cask "font-cantata-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cantataone/CantataOne-Regular.ttf"
  name "Cantata One"
  desc "Modern-face serif typeface by Joana Correia"
  homepage "https://fonts.google.com/specimen/Cantata+One"

  font "CantataOne-Regular.ttf"

  zap :not_required
end
