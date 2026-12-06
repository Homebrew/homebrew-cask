cask "font-playwrite-pl" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritepl/PlaywritePL%5Bwght%5D.ttf"
  name "Playwrite PL"
  desc "School handwriting model for Poland"
  homepage "https://fonts.google.com/specimen/Playwrite+PL"

  font "PlaywritePL[wght].ttf"

  zap :not_required
end
