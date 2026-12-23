cask "font-playwrite-tz-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritetzguides/PlaywriteTZGuides-Regular.ttf"
  name "Playwrite TZ Guides"
  desc "School handwriting font with guides for Tanzania"
  homepage "https://fonts.google.com/specimen/Playwrite+TZ+Guides"

  font "PlaywriteTZGuides-Regular.ttf"

  zap :not_required
end
