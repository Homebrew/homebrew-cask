cask "font-playwrite-au-nsw-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteaunswguides/PlaywriteAUNSWGuides-Regular.ttf"
  name "Playwrite AU NSW Guides"
  desc "School handwriting font with guides for New South Wales"
  homepage "https://fonts.google.com/specimen/Playwrite+AU+NSW+Guides"

  font "PlaywriteAUNSWGuides-Regular.ttf"

  zap :not_required
end
