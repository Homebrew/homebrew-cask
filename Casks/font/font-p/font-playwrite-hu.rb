cask "font-playwrite-hu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritehu/PlaywriteHU%5Bwght%5D.ttf"
  name "Playwrite HU"
  desc "School handwriting model for Hungary"
  homepage "https://fonts.google.com/specimen/Playwrite+HU"

  font "PlaywriteHU[wght].ttf"

  zap :not_required
end
