cask "font-playwrite-ro-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteroguides/PlaywriteROGuides-Regular.ttf"
  name "Playwrite RO Guides"
  desc "School handwriting font with guides for Romania"
  homepage "https://fonts.google.com/specimen/Playwrite+RO+Guides"

  font "PlaywriteROGuides-Regular.ttf"

  zap :not_required
end
