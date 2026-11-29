cask "font-playwrite-mx" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritemx/PlaywriteMX%5Bwght%5D.ttf"
  name "Playwrite MX"
  desc "School handwriting model for Mexico"
  homepage "https://fonts.google.com/specimen/Playwrite+MX"

  font "PlaywriteMX[wght].ttf"

  zap :not_required
end
