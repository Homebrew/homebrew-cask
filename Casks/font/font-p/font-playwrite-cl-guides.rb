cask "font-playwrite-cl-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwriteclguides/PlaywriteCLGuides-Regular.ttf"
  name "Playwrite CL Guides"
  desc "School handwriting font with guides for Chile"
  homepage "https://fonts.google.com/specimen/Playwrite+CL+Guides"

  font "PlaywriteCLGuides-Regular.ttf"

  zap :not_required
end
