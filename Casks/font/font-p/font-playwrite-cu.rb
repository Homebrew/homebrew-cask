cask "font-playwrite-cu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritecu/PlaywriteCU%5Bwght%5D.ttf"
  name "Playwrite CU"
  desc "School handwriting model for Cuba"
  homepage "https://fonts.google.com/specimen/Playwrite+CU"

  font "PlaywriteCU[wght].ttf"

  zap :not_required
end
