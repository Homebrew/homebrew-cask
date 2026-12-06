cask "font-playwrite-in-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteinguides/PlaywriteINGuides-Regular.ttf"
  name "Playwrite IN Guides"
  desc "School handwriting font with guides for India"
  homepage "https://fonts.google.com/specimen/Playwrite+IN+Guides"

  font "PlaywriteINGuides-Regular.ttf"

  zap :not_required
end
