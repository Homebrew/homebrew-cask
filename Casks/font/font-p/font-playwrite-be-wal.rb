cask "font-playwrite-be-wal" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritebewal/PlaywriteBEWAL%5Bwght%5D.ttf"
  name "Playwrite BE WAL"
  desc "School handwriting model for Wallonia"
  homepage "https://fonts.google.com/specimen/Playwrite+BE+WAL"

  font "PlaywriteBEWAL[wght].ttf"

  zap :not_required
end
