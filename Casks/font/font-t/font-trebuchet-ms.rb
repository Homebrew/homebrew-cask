cask "font-trebuchet-ms" do
  version :latest
  sha256 :no_check

  url "https://downloads.sourceforge.net/corefonts/trebuc32.exe"
  name "Trebuchet MS"
  desc "Humanist sans serif designed for reading on screen"
  homepage "https://sourceforge.net/projects/corefonts/files/the%20fonts/final/"

  font "Trebucbd.ttf"
  font "trebuc.ttf"
  font "trebucbi.ttf"
  font "trebucit.ttf"

  zap :not_required
end
