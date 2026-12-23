cask "font-playwrite-no" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteno/PlaywriteNO%5Bwght%5D.ttf"
  name "Playwrite NO"
  desc "School handwriting model for Norway"
  homepage "https://fonts.google.com/specimen/Playwrite+NO"

  font "PlaywriteNO[wght].ttf"

  zap :not_required
end
