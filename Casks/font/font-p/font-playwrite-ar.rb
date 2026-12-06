cask "font-playwrite-ar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritear/PlaywriteAR%5Bwght%5D.ttf"
  name "Playwrite AR"
  desc "School handwriting model for Argentina"
  homepage "https://fonts.google.com/specimen/Playwrite+AR"

  font "PlaywriteAR[wght].ttf"

  zap :not_required
end
