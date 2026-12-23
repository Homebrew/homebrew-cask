cask "font-playwrite-dk-uloopet" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedkuloopet/PlaywriteDKUloopet%5Bwght%5D.ttf"
  name "Playwrite DK Uloopet"
  desc "School handwriting model for Denmark (unlooped)"
  homepage "https://fonts.google.com/specimen/Playwrite+DK+Uloopet"

  font "PlaywriteDKUloopet[wght].ttf"

  zap :not_required
end
