cask "font-playwrite-be-wal-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritebewalguides/PlaywriteBEWALGuides-Regular.ttf"
  name "Playwrite BE WAL Guides"
  desc "School handwriting font with guides for Wallonia"
  homepage "https://fonts.google.com/specimen/Playwrite+BE+WAL+Guides"

  font "PlaywriteBEWALGuides-Regular.ttf"

  zap :not_required
end
