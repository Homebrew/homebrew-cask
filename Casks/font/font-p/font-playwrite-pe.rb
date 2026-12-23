cask "font-playwrite-pe" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritepe/PlaywritePE%5Bwght%5D.ttf"
  name "Playwrite PE"
  desc "School handwriting model for Peru"
  homepage "https://fonts.google.com/specimen/Playwrite+PE"

  font "PlaywritePE[wght].ttf"

  zap :not_required
end
