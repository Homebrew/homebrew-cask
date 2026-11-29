cask "font-playwrite-id-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteidguides/PlaywriteIDGuides-Regular.ttf"
  name "Playwrite ID Guides"
  desc "School handwriting font with guides for Indonesia"
  homepage "https://fonts.google.com/specimen/Playwrite+ID+Guides"

  font "PlaywriteIDGuides-Regular.ttf"

  zap :not_required
end
