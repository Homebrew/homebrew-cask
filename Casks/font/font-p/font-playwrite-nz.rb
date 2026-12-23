cask "font-playwrite-nz" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritenz/PlaywriteNZ%5Bwght%5D.ttf"
  name "Playwrite NZ"
  desc "School handwriting model for New Zealand"
  homepage "https://fonts.google.com/specimen/Playwrite+NZ"

  font "PlaywriteNZ[wght].ttf"

  zap :not_required
end
