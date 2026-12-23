cask "font-playwrite-au-nsw" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteaunsw/PlaywriteAUNSW%5Bwght%5D.ttf"
  name "Playwrite AU NSW"
  desc "School handwriting model for New South Wales"
  homepage "https://fonts.google.com/specimen/Playwrite+AU+NSW"

  font "PlaywriteAUNSW[wght].ttf"

  zap :not_required
end
