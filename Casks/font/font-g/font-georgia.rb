cask "font-georgia" do
  version :latest
  sha256 :no_check

  url "https://downloads.sourceforge.net/corefonts/georgi32.exe"
  name "Georgia"
  desc "Serif typeface designed by Matthew Carter for reading on screens"
  homepage "https://sourceforge.net/projects/corefonts/files/the%20fonts/final/"

  font "Georgia.TTF"
  font "Georgiab.TTF"
  font "Georgiai.TTF"
  font "Georgiaz.TTF"

  zap :not_required
end
