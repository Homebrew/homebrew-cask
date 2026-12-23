cask "font-playwrite-tz" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritetz/PlaywriteTZ%5Bwght%5D.ttf"
  name "Playwrite TZ"
  desc "School handwriting model for Tanzania"
  homepage "https://fonts.google.com/specimen/Playwrite+TZ"

  font "PlaywriteTZ[wght].ttf"

  zap :not_required
end
