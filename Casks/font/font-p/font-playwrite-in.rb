cask "font-playwrite-in" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritein/PlaywriteIN%5Bwght%5D.ttf"
  name "Playwrite IN"
  desc "School handwriting model for India"
  homepage "https://fonts.google.com/specimen/Playwrite+IN"

  font "PlaywriteIN[wght].ttf"

  zap :not_required
end
