cask "font-blokk-neue" do
  version :latest
  sha256 :no_check

  url "https://github.com/los-gordos/BLOKK/raw/master/BLOKKNeue-Regular.otf"
  name "BLOKK Neue"
  desc "Placeholder font that turns text into blocks for wireframes"
  homepage "https://github.com/los-gordos/BLOKK"

  font "BLOKKNeue-Regular.otf"

  zap :not_required
end
