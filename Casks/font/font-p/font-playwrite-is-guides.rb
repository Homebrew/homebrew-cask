cask "font-playwrite-is-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteisguides/PlaywriteISGuides-Regular.ttf"
  name "Playwrite IS Guides"
  desc "School handwriting font with guides for Iceland"
  homepage "https://fonts.google.com/specimen/Playwrite+IS+Guides"

  font "PlaywriteISGuides-Regular.ttf"

  zap :not_required
end
