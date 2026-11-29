cask "font-playwrite-cu-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritecuguides/PlaywriteCUGuides-Regular.ttf"
  name "Playwrite CU Guides"
  desc "School handwriting font with guides for Cuba"
  homepage "https://fonts.google.com/specimen/Playwrite+CU+Guides"

  font "PlaywriteCUGuides-Regular.ttf"

  zap :not_required
end
