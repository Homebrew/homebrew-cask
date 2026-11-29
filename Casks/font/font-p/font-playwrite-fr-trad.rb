cask "font-playwrite-fr-trad" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritefrtrad/PlaywriteFRTrad%5Bwght%5D.ttf"
  name "Playwrite FR Trad"
  desc "School handwriting model for France (traditional)"
  homepage "https://fonts.google.com/specimen/Playwrite+FR+Trad"

  font "PlaywriteFRTrad[wght].ttf"

  zap :not_required
end
