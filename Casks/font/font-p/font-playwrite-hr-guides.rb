cask "font-playwrite-hr-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritehrguides/PlaywriteHRGuides-Regular.ttf"
  name "Playwrite HR Guides"
  desc "School handwriting font with guides for Croatia"
  homepage "https://fonts.google.com/specimen/Playwrite+HR+Guides"

  font "PlaywriteHRGuides-Regular.ttf"

  zap :not_required
end
