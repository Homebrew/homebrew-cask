cask "font-playwrite-br-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritebrguides/PlaywriteBRGuides-Regular.ttf"
  name "Playwrite BR Guides"
  desc "School handwriting font with guides for Brazil"
  homepage "https://fonts.google.com/specimen/Playwrite+BR+Guides"

  font "PlaywriteBRGuides-Regular.ttf"

  zap :not_required
end
