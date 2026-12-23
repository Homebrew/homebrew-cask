cask "font-playwrite-au-tas" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteautas/PlaywriteAUTAS%5Bwght%5D.ttf"
  name "Playwrite AU TAS"
  desc "School handwriting model for Tasmania"
  homepage "https://fonts.google.com/specimen/Playwrite+AU+TAS"

  font "PlaywriteAUTAS[wght].ttf"

  zap :not_required
end
