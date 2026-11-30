cask "font-playwrite-br" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritebr/PlaywriteBR%5Bwght%5D.ttf"
  name "Playwrite BR"
  desc "School handwriting model for Brazil"
  homepage "https://fonts.google.com/specimen/Playwrite+BR"

  font "PlaywriteBR[wght].ttf"

  zap :not_required
end
