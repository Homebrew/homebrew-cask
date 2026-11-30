cask "font-playwrite-au-qld-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteauqldguides/PlaywriteAUQLDGuides-Regular.ttf"
  name "Playwrite AU QLD Guides"
  desc "School handwriting font with guides for Queensland"
  homepage "https://fonts.google.com/specimen/Playwrite+AU+QLD+Guides"

  font "PlaywriteAUQLDGuides-Regular.ttf"

  zap :not_required
end
