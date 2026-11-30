cask "font-playwrite-us-modern" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteusmodern/PlaywriteUSModern%5Bwght%5D.ttf"
  name "Playwrite US Modern"
  desc "School handwriting model for the United States (modern)"
  homepage "https://fonts.google.com/specimen/Playwrite+US+Modern"

  font "PlaywriteUSModern[wght].ttf"

  zap :not_required
end
