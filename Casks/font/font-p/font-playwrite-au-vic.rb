cask "font-playwrite-au-vic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteauvic/PlaywriteAUVIC%5Bwght%5D.ttf"
  name "Playwrite AU VIC"
  desc "School handwriting model for Victoria"
  homepage "https://fonts.google.com/specimen/Playwrite+AU+VIC"

  font "PlaywriteAUVIC[wght].ttf"

  zap :not_required
end
