cask "font-playwrite-dk-loopet" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedkloopet/PlaywriteDKLoopet%5Bwght%5D.ttf"
  name "Playwrite DK Loopet"
  desc "School handwriting model for Denmark (looped)"
  homepage "https://fonts.google.com/specimen/Playwrite+DK+Loopet"

  font "PlaywriteDKLoopet[wght].ttf"

  zap :not_required
end
