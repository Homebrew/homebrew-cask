cask "font-playwrite-au-qld" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteauqld/PlaywriteAUQLD%5Bwght%5D.ttf"
  name "Playwrite AU QLD"
  desc "School handwriting model for Queensland"
  homepage "https://fonts.google.com/specimen/Playwrite+AU+QLD"

  font "PlaywriteAUQLD[wght].ttf"

  zap :not_required
end
