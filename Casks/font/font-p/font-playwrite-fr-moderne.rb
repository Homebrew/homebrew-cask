cask "font-playwrite-fr-moderne" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritefrmoderne/PlaywriteFRModerne%5Bwght%5D.ttf"
  name "Playwrite FR Moderne"
  desc "School handwriting model for France (modern)"
  homepage "https://fonts.google.com/specimen/Playwrite+FR+Moderne"

  font "PlaywriteFRModerne[wght].ttf"

  zap :not_required
end
