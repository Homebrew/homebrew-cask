cask "font-nova-square" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/novasquare/NovaSquare.ttf"
  name "Nova Square"
  desc "Display typeface by Wojciech Kalinowski"
  homepage "https://fonts.google.com/specimen/Nova+Square"

  font "NovaSquare.ttf"

  zap :not_required
end
