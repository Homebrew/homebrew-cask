cask "font-playwrite-ie-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteieguides/PlaywriteIEGuides-Regular.ttf"
  name "Playwrite IE Guides"
  desc "School handwriting font with guides for Ireland"
  homepage "https://fonts.google.com/specimen/Playwrite+IE+Guides"

  font "PlaywriteIEGuides-Regular.ttf"

  zap :not_required
end
