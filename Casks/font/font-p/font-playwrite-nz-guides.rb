cask "font-playwrite-nz-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritenzguides/PlaywriteNZGuides-Regular.ttf"
  name "Playwrite NZ Guides"
  desc "School handwriting font with guides for New Zealand"
  homepage "https://fonts.google.com/specimen/Playwrite+NZ+Guides"

  font "PlaywriteNZGuides-Regular.ttf"

  zap :not_required
end
