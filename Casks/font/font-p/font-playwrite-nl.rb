cask "font-playwrite-nl" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritenl/PlaywriteNL%5Bwght%5D.ttf"
  name "Playwrite NL"
  desc "School handwriting model for the Netherlands"
  homepage "https://fonts.google.com/specimen/Playwrite+NL"

  font "PlaywriteNL[wght].ttf"

  zap :not_required
end
