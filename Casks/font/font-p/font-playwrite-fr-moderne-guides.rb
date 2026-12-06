cask "font-playwrite-fr-moderne-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritefrmoderneguides/PlaywriteFRModerneGuides-Regular.ttf"
  name "Playwrite FR Moderne Guides"
  desc "School handwriting font with guides for France (modern)"
  homepage "https://fonts.google.com/specimen/Playwrite+FR+Moderne+Guides"

  font "PlaywriteFRModerneGuides-Regular.ttf"

  zap :not_required
end
