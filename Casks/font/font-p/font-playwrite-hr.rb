cask "font-playwrite-hr" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritehr/PlaywriteHR%5Bwght%5D.ttf"
  name "Playwrite HR"
  desc "School handwriting model for Croatia"
  homepage "https://fonts.google.com/specimen/Playwrite+HR"

  font "PlaywriteHR[wght].ttf"

  zap :not_required
end
