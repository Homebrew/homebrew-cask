cask "font-playwrite-ca-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritecaguides/PlaywriteCAGuides-Regular.ttf"
  name "Playwrite CA Guides"
  desc "School handwriting font with guides for Canada"
  homepage "https://fonts.google.com/specimen/Playwrite+CA+Guides"

  font "PlaywriteCAGuides-Regular.ttf"

  zap :not_required
end
