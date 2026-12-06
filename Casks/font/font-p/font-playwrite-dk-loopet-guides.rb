cask "font-playwrite-dk-loopet-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedkloopetguides/PlaywriteDKLoopetGuides-Regular.ttf"
  name "Playwrite DK Loopet Guides"
  desc "School handwriting font with guides for Denmark (looped)"
  homepage "https://fonts.google.com/specimen/Playwrite+DK+Loopet+Guides"

  font "PlaywriteDKLoopetGuides-Regular.ttf"

  zap :not_required
end
