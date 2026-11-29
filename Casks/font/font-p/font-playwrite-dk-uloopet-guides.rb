cask "font-playwrite-dk-uloopet-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedkuloopetguides/PlaywriteDKUloopetGuides-Regular.ttf"
  name "Playwrite DK Uloopet Guides"
  desc "School handwriting font with guides for Denmark (unlooped)"
  homepage "https://fonts.google.com/specimen/Playwrite+DK+Uloopet+Guides"

  font "PlaywriteDKUloopetGuides-Regular.ttf"

  zap :not_required
end
