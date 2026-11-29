cask "font-playwrite-vn-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritevnguides/PlaywriteVNGuides-Regular.ttf"
  name "Playwrite VN Guides"
  desc "School handwriting font with guides for Vietnam"
  homepage "https://fonts.google.com/specimen/Playwrite+VN+Guides"

  font "PlaywriteVNGuides-Regular.ttf"

  zap :not_required
end
