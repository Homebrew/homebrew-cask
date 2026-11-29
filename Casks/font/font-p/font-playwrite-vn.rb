cask "font-playwrite-vn" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritevn/PlaywriteVN%5Bwght%5D.ttf"
  name "Playwrite VN"
  desc "School handwriting model for Vietnam"
  homepage "https://fonts.google.com/specimen/Playwrite+VN"

  font "PlaywriteVN[wght].ttf"

  zap :not_required
end
