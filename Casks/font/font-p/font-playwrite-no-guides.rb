cask "font-playwrite-no-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritenoguides/PlaywriteNOGuides-Regular.ttf"
  name "Playwrite NO Guides"
  desc "School handwriting font with guides for Norway"
  homepage "https://fonts.google.com/specimen/Playwrite+NO+Guides"

  font "PlaywriteNOGuides-Regular.ttf"

  zap :not_required
end
