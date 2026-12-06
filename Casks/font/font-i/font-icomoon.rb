cask "font-icomoon" do
  version :latest
  sha256 :no_check

  url "https://github.com/Keyamoon/IcoMoon-Free/archive/refs/heads/master.tar.gz"
  name "IcoMoon"
  desc "Icon font from the IcoMoon collection"
  homepage "https://icomoon.io/"

  font "IcoMoon-Free-master/Font/IcoMoon-Free.ttf"

  zap :not_required
end
