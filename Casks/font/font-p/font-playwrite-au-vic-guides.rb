cask "font-playwrite-au-vic-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteauvicguides/PlaywriteAUVICGuides-Regular.ttf"
  name "Playwrite AU VIC Guides"
  desc "School handwriting font with guides for Victoria"
  homepage "https://fonts.google.com/specimen/Playwrite+AU+VIC+Guides"

  font "PlaywriteAUVICGuides-Regular.ttf"

  zap :not_required
end
