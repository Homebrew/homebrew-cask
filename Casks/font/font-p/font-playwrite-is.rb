cask "font-playwrite-is" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteis/PlaywriteIS%5Bwght%5D.ttf"
  name "Playwrite IS"
  desc "School handwriting model for Iceland"
  homepage "https://fonts.google.com/specimen/Playwrite+IS"

  font "PlaywriteIS[wght].ttf"

  zap :not_required
end
