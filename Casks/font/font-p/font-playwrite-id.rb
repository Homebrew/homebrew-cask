cask "font-playwrite-id" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteid/PlaywriteID%5Bwght%5D.ttf"
  name "Playwrite ID"
  desc "School handwriting model for Indonesia"
  homepage "https://fonts.google.com/specimen/Playwrite+ID"

  font "PlaywriteID[wght].ttf"

  zap :not_required
end
