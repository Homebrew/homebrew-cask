cask "font-playwrite-co-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritecoguides/PlaywriteCOGuides-Regular.ttf"
  name "Playwrite CO Guides"
  desc "School handwriting font with guides for Colombia"
  homepage "https://fonts.google.com/specimen/Playwrite+CO+Guides"

  font "PlaywriteCOGuides-Regular.ttf"

  zap :not_required
end
